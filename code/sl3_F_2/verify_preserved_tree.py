"""Compare saved research trees without following links or opening IPC objects.

This checks filesystem preservation only; it proves no mathematical theorem.
Generated inventory output is excluded from both trees to avoid self-reference.
"""
from pathlib import Path
import argparse
import hashlib
import json
import os
import stat
from datetime import datetime, timezone


def inventory(root, excludes):
    root = Path(root).absolute()
    root_stat = root.lstat()
    assert stat.S_ISDIR(root_stat.st_mode), 'Root must be an ordinary directory.'
    device = root_stat.st_dev
    records, errors, skipped = {}, [], []

    def excluded(rel):
        return any(rel == prefix or rel.startswith(prefix+'/') for prefix in excludes)

    for directory, directories, names, descriptor in os.fwalk(root, follow_symlinks=False):
        relative = Path(directory).relative_to(root).as_posix()
        directories[:] = sorted(name for name in directories
                                if not excluded(name if relative == '.' else relative+'/'+name))
        if relative == '.':
            records['.'] = dict(kind='directory', mode=stat.S_IMODE(root_stat.st_mode))
        for name in sorted(directories+names):
            rel = name if relative == '.' else relative+'/'+name
            if excluded(rel):
                continue
            try:
                before = os.stat(name, dir_fd=descriptor, follow_symlinks=False)
                mode = stat.S_IMODE(before.st_mode)
                if stat.S_ISLNK(before.st_mode):
                    records[rel] = dict(kind='symlink', target=os.readlink(name, dir_fd=descriptor))
                elif stat.S_ISDIR(before.st_mode):
                    if before.st_dev != device:
                        directories.remove(name)
                        raise RuntimeError('Refuse to traverse a different filesystem.')
                    records[rel] = dict(kind='directory', mode=mode)
                elif stat.S_ISREG(before.st_mode):
                    fd = os.open(name, os.O_RDONLY | os.O_NOFOLLOW | os.O_NONBLOCK, dir_fd=descriptor)
                    try:
                        opened = os.fstat(fd)
                        if not stat.S_ISREG(opened.st_mode) or opened.st_dev != device:
                            raise RuntimeError('Refuse to read a special or different-filesystem object.')
                        if (opened.st_dev, opened.st_ino) != (before.st_dev, before.st_ino):
                            raise RuntimeError('File identity changed before reading.')
                        digest = hashlib.sha256()
                        while True:
                            block = os.read(fd, 8*1024*1024)
                            if not block:
                                break
                            digest.update(block)
                        after = os.fstat(fd)
                    finally:
                        os.close(fd)
                    signature = lambda s: (s.st_dev, s.st_ino, s.st_size, s.st_mtime_ns,
                                           s.st_ctime_ns, s.st_mode)
                    if signature(before) != signature(after):
                        raise RuntimeError('File changed during hashing.')
                    records[rel] = dict(kind='file', mode=mode, size=after.st_size,
                                        sha256=digest.hexdigest())
                else:
                    skipped.append(dict(path=rel, mode=before.st_mode,
                                        reason='Runtime IPC/device object; no content opened.'))
            except (OSError, RuntimeError) as error:
                errors.append(dict(path=rel, error=str(error)))
    return records, errors, skipped


def compare(source, destination, output, excludes=()):
    source, destination, output = [Path(p).absolute() for p in (source, destination, output)]
    assert source != destination and source != output and destination != output
    omit = {'.git', *excludes}
    for root in (source, destination):
        try:
            rel = output.relative_to(root).as_posix()
        except ValueError:
            continue
        assert rel != '.'
        omit.add(rel)
    output.mkdir(parents=True, exist_ok=True)
    started = datetime.now(timezone.utc).isoformat()
    source_records, source_errors, source_skipped = inventory(source, omit)
    saved_records, saved_errors, saved_skipped = inventory(destination, omit)
    missing = sorted(set(source_records)-set(saved_records))
    changed = sorted(p for p in source_records.keys() & saved_records.keys()
                     if source_records[p] != saved_records[p])
    for label, records in [('source', source_records), ('saved', saved_records)]:
        with (output/(label+'.jsonl')).open('w') as stream:
            for path in sorted(records):
                stream.write(json.dumps(dict(path=path, **records[path]), sort_keys=True)+'\n')
    passed = not (source_errors or saved_errors or missing or changed)
    result = dict(status='ALL_INCLUDED_SOURCE_PATHS_PRESERVED_PASS' if passed else 'PRESERVATION_DIFFERENCE_OR_UNSTABLE_FILE_REVIEW_REQUIRED',
                  started_utc=started, stopped_utc=datetime.now(timezone.utc).isoformat(),
                  source=str(source), destination=str(destination), excluded_prefixes=sorted(omit),
                  source_paths=len(source_records), saved_paths=len(saved_records),
                  source_regular_files=sum(r['kind']=='file' for r in source_records.values()),
                  source_regular_bytes=sum(r.get('size', 0) for r in source_records.values()),
                  missing=missing, changed=changed,
                  saved_extra_paths=sorted(set(saved_records)-set(source_records)),
                  source_errors=source_errors, saved_errors=saved_errors,
                  source_runtime_specials_not_opened=source_skipped,
                  saved_runtime_specials_not_opened=saved_skipped,
                  symlinks_recorded_as_links=True, RAM_stream_bodies_read=False,
                  source_inventory_sha256=hashlib.sha256((output/'source.jsonl').read_bytes()).hexdigest(),
                  saved_inventory_sha256=hashlib.sha256((output/'saved.jsonl').read_bytes()).hexdigest())
    (output/'report.json').write_text(json.dumps(result, indent=2)+'\n')
    return result


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('source')
    parser.add_argument('destination')
    parser.add_argument('output')
    parser.add_argument('--exclude', action='append', default=[])
    args = parser.parse_args()
    result = compare(args.source, args.destination, args.output, args.exclude)
    print(json.dumps(result, indent=2))
    raise SystemExit(0 if result['status'].endswith('_PASS') else 1)
