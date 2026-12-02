# defaultdist

The distance between nodes in separate connected components

type: [double](/docs/d/graph-viz/dot-language/attribute-types/double), default: `1+(avg. len)*sqrt(|V|)`, minimum: `epsilon`

If set too small, connected components may overlap.

Only applicable if `[pack](/docs/d/graph-viz/dot-language/attributes/pack)=false`.

_Valid on:_

  * Graphs



**Note:** [neato](/docs/layouts/neato/) only.
