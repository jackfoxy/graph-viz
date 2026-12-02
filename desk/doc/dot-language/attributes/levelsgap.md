# levelsgap

strictness of neato level constraints

type: [double](/docs/d/graph-viz/dot-language/attribute-types/double), default: `0.0`

Specifies strictness of level constraints in [neato](/docs/layouts/neato/) when `[mode](/docs/d/graph-viz/dot-language/attributes/mode)="ipsep"` or `[mode](/docs/d/graph-viz/dot-language/attributes/mode)=hier`.

Larger positive values mean stricter constraints, which demand more separation between levels. On the other hand, negative values will relax the constraints by allowing some overlap between the levels.

_Valid on:_

  * Graphs



**Note:** [neato](/docs/layouts/neato/) only. _
