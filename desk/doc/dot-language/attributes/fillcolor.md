# fillcolor

Color used to fill the background of a node or cluster

type: [color](/docs/d/graph-viz/dot-language/attribute-types/color) | [colorList](/docs/d/graph-viz/dot-language/attribute-types/color-list), default: `lightgrey` (nodes) , `black` (clusters)

Assuming `[style](/docs/d/graph-viz/dot-language/attributes/style)=filled`, or a filled [arrowhead](/docs/d/graph-viz/dot-language/attributes/arrowhead).

If `fillcolor` is not defined, [color](/docs/d/graph-viz/dot-language/attributes/color) is used. (For clusters, if `color` is not defined, [bgcolor](/docs/d/graph-viz/dot-language/attributes/bgcolor) is used.) If this is not defined, the default is used, except for `[shape](/docs/d/graph-viz/dot-language/attributes/shape)=point` or when the output format is `MIF`, which use black by default.

If the value is a [colorList](/docs/d/graph-viz/dot-language/attribute-types/color-list), a gradient fill is used. By default, this is a linear fill; setting `[style](/docs/d/graph-viz/dot-language/attributes/style)=radial` will cause a radial fill. At present, only two colors are used. If the second color (after a colon) is missing, the default color is used for it.

See also the [gradientangle](/docs/d/graph-viz/dot-language/attributes/gradientangle) attribute for setting the gradient angle.

Note that a cluster inherits the root graph's attributes if defined. Thus, if the root graph has defined a `fillcolor`, this will override a [color](/docs/d/graph-viz/dot-language/attributes/color) or [bgcolor](/docs/d/graph-viz/dot-language/attributes/bgcolor) attribute set for the cluster.

_Valid on:_

  * Nodes
  * Edges
  * Clusters
