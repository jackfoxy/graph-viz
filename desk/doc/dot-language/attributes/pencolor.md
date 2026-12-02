# pencolor

Color used to draw the bounding box around a cluster

type: [color](/docs/d/graph-viz/dot-language/attribute-types/color), default: `black`

If `pencolor` is not defined, [color](/docs/d/graph-viz/dot-language/attributes/color) is used.

If [color](/docs/d/graph-viz/dot-language/attributes/color) is not defined, [bgcolor](/docs/d/graph-viz/dot-language/attributes/bgcolor) is used.

If [bgcolor](/docs/d/graph-viz/dot-language/attributes/bgcolor) is not defined, the default is used.

Note that a cluster inherits the root graph's attributes if defined. Thus, if the root graph has defined a `pencolor`, this will override a [color](/docs/d/graph-viz/dot-language/attributes/color) or [bgcolor](/docs/d/graph-viz/dot-language/attributes/bgcolor) attribute set for the cluster.

_Valid on:_

  * Clusters
