"""Retain future incremental proof streams in compressed anonymous RAM.

The existing live root interface and its authenticated independent checker are
preserved. Frozen live_cube_runner sources are not modified. Retained streams
can be normalized to ordinary positive LRAT over the exact final static CNF.
The normalizer is a translator, not a trusted proof checker: its output must
pass lrat-check and then the requested Lean certificate replay.
"""
import gzip
import hashlib
import os
import subprocess
import threading
import time
from collections import Counter
from pathlib import Path

from live_cube_runner import CHECKER, SOLVER, Leaf, write_all


def fd_sha256(fd):
    digest = hashlib.sha256()
    offset = 0
    while data := os.pread(fd, 1024 * 1024, offset):
        digest.update(data)
        offset += len(data)
    return digest.hexdigest()


class CapturedRoot(Leaf):
    """Full-root Leaf with bounded compressed retention; no cube variables."""

    def __init__(self, cpu, n, formula, count, freeze, epoch=0, seed=0,
                 max_compressed_bytes=16 * 1024**3, start_run=True):
        assert max_compressed_bytes > 0
        self.name, self.include, self.exclude = 'tau-root', [], []
        self.cpu, self.mode, self.n0, self.k = cpu, 'full', n, 0
        self.started, self.epoch, self.maximum = time.time(), epoch, n
        self.capture_errors, self.capture_finished = [], False
        self.uncompressed_bytes = 0
        self.stream_digest = hashlib.sha256()
        self.proof = os.memfd_create('sl3-live-proof-gzip')
        self.axioms = os.memfd_create('sl3-live-authenticated-axioms')
        self.slog = os.memfd_create('sl3-live-solver-log')
        self.clog = os.memfd_create('sl3-live-checker-log')
        write_all(self.axioms, formula)
        solver_read, solver_write = os.pipe()
        checker_read, checker_write = os.pipe()
        authorized = os.open(f'/proc/self/fd/{self.axioms}', os.O_RDONLY)
        self.checker = subprocess.Popen(
            ['taskset', '-c', str(cpu), str(CHECKER), f'/proc/self/fd/{authorized}'],
            pass_fds=(authorized,), stdin=checker_read, stdout=self.clog,
            stderr=self.clog, start_new_session=True)
        os.close(authorized)
        os.close(checker_read)
        self.solver = subprocess.Popen(
            ['taskset', '-c', str(cpu), str(SOLVER), str(solver_write), str(seed)],
            pass_fds=(solver_write,), stdin=subprocess.PIPE, stdout=self.slog,
            stderr=self.slog, start_new_session=True, bufsize=0)
        os.close(solver_write)

        def capture():
            try:
                with os.fdopen(os.dup(self.proof), 'wb') as target:
                    with gzip.GzipFile(fileobj=target, mode='wb', compresslevel=1,
                                       mtime=0) as compressed:
                        while data := os.read(solver_read, 262144):
                            compressed.write(data)
                            compressed.flush()
                            target.flush()
                            if os.fstat(self.proof).st_size > max_compressed_bytes:
                                raise RuntimeError('compressed RAM proof limit exceeded')
                            self.stream_digest.update(data)
                            self.uncompressed_bytes += len(data)
                            write_all(checker_write, data)
                self.capture_finished = True
            except Exception as error:
                self.capture_errors.append(repr(error))
            finally:
                os.close(solver_read)
                os.close(checker_write)

        self.capture_thread = threading.Thread(target=capture, daemon=True)
        self.capture_thread.start()
        self.lock = threading.Lock()
        self.lock.acquire()
        header = f'add {epoch} {n} {count} {len(freeze)}\n'
        if freeze:
            header += ' '.join(map(str, freeze)) + '\n'

        def feed():
            try:
                self.command(header.encode() + formula + (b'run\n' if start_run else b''))
            finally:
                self.lock.release()
        threading.Thread(target=feed, daemon=True).start()

    def capture_info(self):
        assert not self.capture_thread.is_alive(), 'capture still running'
        assert self.capture_finished and not self.capture_errors, self.capture_errors
        return dict(proof_path=f'/proc/{os.getpid()}/fd/{self.proof}',
                    proof_format='gzip authenticated incremental live events',
                    compressed_bytes=os.fstat(self.proof).st_size,
                    compressed_sha256=fd_sha256(self.proof),
                    stream_bytes=self.uncompressed_bytes,
                    stream_sha256=self.stream_digest.hexdigest())

    def close(self):
        self.capture_thread.join(timeout=5)
        assert not self.capture_thread.is_alive(), 'capture did not terminate'
        super().close()
        os.close(self.proof)


def final_cnf_memfd(leaf, n, count):
    """Snapshot exact authenticated clause order, including appended packets."""
    fd = os.memfd_create('sl3-live-final-static-cnf')
    write_all(fd, f'p cnf {n} {count}\n'.encode())
    offset = 0
    while data := os.pread(leaf.axioms, 1024 * 1024, offset):
        write_all(fd, data)
        offset += len(data)
    return fd


def _clauses(file, n):
    current = []
    for line in file:
        if line.startswith('c'):
            continue
        for token in line.split():
            lit = int(token)
            assert abs(lit) <= n, 'literal outside final CNF'
            if lit:
                current.append(lit)
            else:
                yield tuple(sorted(set(current)))
                current = []
    assert not current, 'unterminated final CNF clause'


def normalize_live_lrat(proof_path, cnf_path, output_fd, max_output_bytes=None):
    """Authenticate originals and map incremental events to standard LRAT.

    Every final original is available initially. Earlier derivations therefore
    remain valid after adding the later necessary clauses. A weakened clause
    is retained until all live/restoration references disappear, so restoration
    never introduces an unchecked LRAT axiom. Derived clauses always get fresh
    IDs; solver IDs may be reused. Positive hints must name current live IDs.
    """
    live, weakened, references = {}, {}, Counter()
    events = Counter()
    original_count, result = 0, None
    output_bytes = os.fstat(output_fd).st_size

    def emit(data):
        nonlocal output_bytes
        assert max_output_bytes is None or output_bytes + len(data) <= max_output_bytes, \
            'normalized RAM proof limit exceeded'
        write_all(output_fd, data)
        output_bytes += len(data)

    with open(cnf_path, 'r') as formula:
        header = formula.readline().split()
        assert len(header) == 4 and header[:2] == ['p', 'cnf']
        n, count = map(int, header[2:])
        assert n >= 0 and count >= 0
        originals = iter(_clauses(formula, n))
        last_id = count

        def hold(entry):
            references[entry[0]] += 1

        def release(entry):
            nid = entry[0]
            references[nid] -= 1
            assert references[nid] >= 0
            if not references[nid]:
                emit(f'{last_id} d {nid} 0\n'.encode())
                del references[nid]

        with gzip.open(proof_path, 'rt') as proof:
            for line in proof:
                words = line.split()
                assert words and result is None, 'missing event or data after conclusion'
                tag = words[0]
                values = list(map(int, words[1:]))
                events[tag] += 1
                if tag in ('o', 'r', 'a'):
                    assert values and values[0] > 0 and values[0] not in live
                    sid = values[0]
                    end = values.index(0, 1)
                    raw = values[1:end]
                    assert all(0 < abs(lit) <= n for lit in raw)
                    clause = tuple(sorted(set(raw)))
                    tail = values[end+1:]
                    if tag == 'o':
                        assert not tail and original_count < count
                        assert clause == next(originals), 'unauthorized original clause'
                        original_count += 1
                        entry = (original_count, clause)
                    elif tag == 'r':
                        assert not tail and sid in weakened, 'unjustified restoration'
                        entry = weakened.pop(sid)
                        assert entry[1] == clause, 'restored clause differs'
                        hold(entry)  # transfer restoration reference before releasing it
                        release(entry)
                    else:
                        assert tail and tail[-1] == 0 and 0 not in tail[:-1]
                        hints = tail[:-1]
                        assert all(h > 0 and h in live for h in hints), 'invalid live hint'
                        last_id += 1
                        mapped = [live[h][0] for h in hints]
                        # Lean's text parser requires exactly one separator,
                        # including an empty clause or empty hint list.
                        emit((' '.join(map(str,[last_id,*raw,0,*mapped,0]))+'\n').encode())
                        entry = (last_id, clause)
                    live[sid] = entry
                    if tag != 'r':
                        hold(entry)
                elif tag == 'd':
                    assert len(values) == 1 and values[0] in live
                    release(live.pop(values[0]))
                elif tag == 'w':
                    assert len(values) == 1 and values[0] in live
                    sid = values[0]
                    if sid in weakened:
                        release(weakened[sid])
                    weakened[sid] = live[sid]
                    hold(weakened[sid])
                elif tag == 's':
                    assert len(values) == 1
                    if values[0] in weakened:
                        release(weakened.pop(values[0]))
                elif tag == 'z':
                    assert values == [20], 'only a completed UNSAT stream can be normalized'
                    result = 20
                else:
                    raise AssertionError(f'unsupported proof event {tag}')
        assert result == 20, 'unfinished proof stream'
        remaining = sum(1 for _ in originals)
        assert original_count + remaining == count, 'final CNF clause count mismatch'
    return dict(final_variables=n, final_clauses=count,
                authenticated_original_events=original_count,
                unused_final_originals=remaining, events=dict(events),
                normalized_lrat_bytes=os.fstat(output_fd).st_size,
                normalized_lrat_sha256=fd_sha256(output_fd))
