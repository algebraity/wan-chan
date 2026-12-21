# Ordinary replay

The frozen master replayed without `--freeze` and passed in 17.2305603561 seconds. It exactly reproduced `data.json` from the immutable predecessors and peer receipts. The source SHA256 is `72a315f36ccea3dbb1a29c87c6947267a8acefff4bd231ad9433489c92f33ad0`; the data SHA256 is `895317c6bab02850c926b25a19770e28d3722a8f313d595f089d9f6d1de30175`. No primary data, source, certificate or receipt was changed by this replay.

This is the complete scoped B7 composition. Independent review of this composition, root replay, full Lean composition and production admission are separate gates. The global certified ordinary tensor rank remains 18–19.
