# diredgeconstraints

Whether to constrain most edges to point downwards

type: [string](/docs/d/graph-viz/dot-language/attribute-types/string) | [bool](/docs/d/graph-viz/dot-language/attribute-types/bool), default: `false`

If true, constraints are generated for each edge in the largest (heuristic) directed acyclic subgraph such that the edge must point downwards.

Only valid when `[mode](/docs/d/graph-viz/dot-language/attributes/mode)="ipsep"`.

If `hier`, generates level constraints similar to those used with `[mode](/docs/d/graph-viz/dot-language/attributes/mode)="hier"`. The main difference is that, in the latter case, only these constraints are involved, so a faster solver can be used.

_Valid on:_

  * Graphs



**Note:** [neato](/docs/layouts/neato/) only.
