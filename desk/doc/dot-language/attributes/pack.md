# pack

Whether each connected component of the graph should be laid out separately, and then the graphs packed together.

type: [bool](/docs/d/graph-viz/dot-language/attribute-types/bool) | [int](/docs/d/graph-viz/dot-language/attribute-types/int), default: `false`

If `pack` has an integral value, this is used as the size, in [points](/docs/d/graph-viz/dot-language/attributes#points),of a margin around each part; otherwise, a default margin of `8` is used.

If pack is interpreted as `false`, the entire graph is laid out together. The granularity and method of packing is influenced by the [packmode](/docs/d/graph-viz/dot-language/attributes/packmode) attribute.

For layouts which always do packing, such as `twopi`, the `pack` attribute is just used to set the margin.

`pack` is treated as true if the value of pack is `true` (case-insensitive) or a non-negative integer.

_Valid on:_

  * Graphs
