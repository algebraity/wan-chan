#!/usr/bin/env python3
"""Remove process identifiers while preserving a search's mathematical record.

The canonical digest commits to the projected JSON value, independently of
whitespace and dictionary ordering. Historical whole-file digests remain
commitments to the original bytes; they are never reinterpreted as new digests.
"""
import argparse
import hashlib
import json
from pathlib import Path

PRIVATE_KEYS = {
    'controller_pid', 'worker_pid', 'worker_pids', 'worker_states', 'pid',
    'cpu', 'pid_alive', 'controller_wchan_at_pause', 'baseline_worker_paused',
    'last_protocol_lines', 'protocol_lines',
}
DECISIVE_KEYS = (
    'status', 'epoch', 'conflicts', 'decisions', 'redundant', 'result',
    'exitcode', 'stderr_bytes', 'stderr_sha256', 'independent_sat_verification',
)

def project(value):
    if isinstance(value, list):
        return [project(x) for x in value]
    if not isinstance(value, dict):
        return value
    result = {k: project(v) for k, v in value.items()
              if k not in PRIVATE_KEYS and k not in {'decisive_worker', 'process_observation'}}
    if isinstance(value.get('workers'), dict):
        result.pop('workers', None)
        result['acknowledged_search_count'] = len(value['workers'])
        result['acknowledged_epochs'] = sorted({s['epoch'] for s in value['workers'].values()
                                                if 'epoch' in s})
    if 'decisive_worker' in value:
        seed = value['decisive_worker']
        result['decisive_seed'] = seed
        states = value.get('worker_states', {})
        if str(seed) in states:
            decisive = states[str(seed)]
            result['decisive_run_statistics'] = {
                k: decisive[k] for k in DECISIVE_KEYS if k in decisive}
    if isinstance(value.get('worker_states'), dict):
        states = list(value['worker_states'].values())
        result['aggregate_search_statistics'] = {
            k: sum(s.get(k, 0) for s in states)
            for k in ['conflicts', 'decisions', 'redundant']
            if any(k in s for s in states)}
    if isinstance(value.get('process_observation'), dict):
        result['historical_run_observation'] = project(value['process_observation'])
    if 'decisive_worker' in value:
        # Historical replay readers use this key for the reproducible seed.
        # It is an integer seed index, never an operating-system process ID.
        result['decisive_worker'] = value['decisive_worker']
    return result

def canonical_bytes(value):
    return json.dumps(project(value), sort_keys=True, separators=(',', ':'),
                      ensure_ascii=False).encode('utf-8')

def canonical_sha256(value):
    return hashlib.sha256(canonical_bytes(value)).hexdigest()

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('original', type=Path)
    parser.add_argument('publication', type=Path)
    args = parser.parse_args()
    raw = json.loads(args.original.read_text())
    public = json.loads(args.publication.read_text())
    expected = project(raw)
    assert public == expected, 'Publication does not equal the exact mathematical projection'
    assert project(public) == public, 'Publication contains excluded operational fields'
    print(json.dumps({'status': 'EXACT_MATHEMATICAL_PROJECTION_CHECKED',
                      'historical_raw_sha256': hashlib.sha256(args.original.read_bytes()).hexdigest(),
                      'publication_sha256': hashlib.sha256(args.publication.read_bytes()).hexdigest(),
                      'canonical_mathematical_sha256': canonical_sha256(raw)}, indent=2))

if __name__ == '__main__':
    main()
