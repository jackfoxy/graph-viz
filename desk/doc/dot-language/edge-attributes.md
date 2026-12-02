# Edge Attributes

Attributes you can set on graph edges

Examples of edge statements:

`edge [name0=val0]`
sets default edge attribute name0 to val0.
Any edge appearing after this inherits the new default attributes.

`n1 -> n2 [name1=val1]` or `n1 -- n2 [name1=val1]`
creates directed or undirected edge between nodes n1 and n2 and sets its attributes according to the optional list and default attributes for edges.

- [arrowhead](/docs/d/graph-viz/dot-language/attributes/arrowhead) - Style of arrowhead on the head node of an edge.
- [arrowsize](/docs/d/graph-viz/dot-language/attributes/arrowsize) - Multiplicative scale factor for arrowheads.
- [arrowtail](/docs/d/graph-viz/dot-language/attributes/arrowtail) - Style of arrowhead on the tail node of an edge.
- [class](/docs/d/graph-viz/dot-language/attributes/class) - Classnames to attach to the node, edge, graph, or cluster's SVG element.
  For [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [color](/docs/d/graph-viz/dot-language/attributes/color) - Basic drawing color for graphics, not text.
- [colorscheme](/docs/d/graph-viz/dot-language/attributes/colorscheme) - A color scheme namespace: the context for interpreting color names.
- [comment](/docs/d/graph-viz/dot-language/attributes/comment) - Comments are inserted into output.
- [constraint](/docs/d/graph-viz/dot-language/attributes/constraint) - If false, the edge is not used in ranking the nodes.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [decorate](/docs/d/graph-viz/dot-language/attributes/decorate) - Whether to connect the edge label to the edge with a line.
- [dir](/docs/d/graph-viz/dot-language/attributes/dir) - Edge type for drawing arrowheads.
- [edgehref](/docs/d/graph-viz/dot-language/attributes/edgehref) - Synonym for [edgeURL](/docs/d/graph-viz/dot-language/attributes/edge-url).
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [edgetarget](/docs/d/graph-viz/dot-language/attributes/edgetarget) - Browser window to use for the [edgeURL](/docs/d/graph-viz/dot-language/attributes/edge-url) link.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [edgetooltip](/docs/d/graph-viz/dot-language/attributes/edgetooltip) - Tooltip annotation attached to the non-label part of an edge.
  For [cmap](https://www.graphviz.org/docs/outputs/cmap/), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [edgeURL](/docs/d/graph-viz/dot-language/attributes/edge-url) - The link for the non-label parts of an edge.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [fillcolor](/docs/d/graph-viz/dot-language/attributes/fillcolor) - Color used to fill the background of a node or cluster.
- [fontcolor](/docs/d/graph-viz/dot-language/attributes/fontcolor) - Color used for text.
- [fontname](/docs/d/graph-viz/dot-language/attributes/fontname) - Font used for text.
- [fontsize](/docs/d/graph-viz/dot-language/attributes/fontsize) - Font size, [in points](https://www.graphviz.org/doc/info/attrs.html#points), used for text.
- [head_lp](/docs/d/graph-viz/dot-language/attributes/head_lp) - Center position of an edge's head label.
  For write only.
- [headclip](/docs/d/graph-viz/dot-language/attributes/headclip) - If true, the head of an edge is clipped to the boundary of the head node.
- [headhref](/docs/d/graph-viz/dot-language/attributes/headhref) - Synonym for [headURL](/docs/d/graph-viz/dot-language/attributes/head-url).
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [headlabel](/docs/d/graph-viz/dot-language/attributes/headlabel) - Text label to be placed near head of edge.
- [headport](/docs/d/graph-viz/dot-language/attributes/headport) - Indicates where on the head node to attach the head of the edge.
- [headtarget](/docs/d/graph-viz/dot-language/attributes/headtarget) - Browser window to use for the [headURL](/docs/d/graph-viz/dot-language/attributes/head-url) link.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [headtooltip](/docs/d/graph-viz/dot-language/attributes/headtooltip) - Tooltip annotation attached to the head of an edge.
  For [cmap](https://www.graphviz.org/docs/outputs/cmap/), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [headURL](/docs/d/graph-viz/dot-language/attributes/head-url) - If defined, `headURL` is output as part of the head label of the edge.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [href](/docs/d/graph-viz/dot-language/attributes/href) - Synonym for [URL](/docs/d/graph-viz/dot-language/attributes/url).
  For map, [postscript](https://www.graphviz.org/docs/outputs/ps/), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [id](/docs/d/graph-viz/dot-language/attributes/id) - Identifier for graph objects.
  For map, [postscript](https://www.graphviz.org/docs/outputs/ps/), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [label](/docs/d/graph-viz/dot-language/attributes/label) - Text label attached to objects.
- [labelangle](/docs/d/graph-viz/dot-language/attributes/labelangle) - The angle (in degrees) in polar coordinates of the head & tail edge labels.
- [labeldistance](/docs/d/graph-viz/dot-language/attributes/labeldistance) - Scaling factor for the distance of [headlabel](/docs/d/graph-viz/dot-language/attributes/headlabel) / [taillabel](/docs/d/graph-viz/dot-language/attributes/taillabel) from the head / tail nodes.
- [labelfloat](/docs/d/graph-viz/dot-language/attributes/labelfloat) - If true, allows edge labels to be less constrained in position.
- [labelfontcolor](/docs/d/graph-viz/dot-language/attributes/labelfontcolor) - Color used for [headlabel](/docs/d/graph-viz/dot-language/attributes/headlabel) and [taillabel](/docs/d/graph-viz/dot-language/attributes/taillabel).
- [labelfontname](/docs/d/graph-viz/dot-language/attributes/labelfontname) - Font for `headlabel` and `taillabel`.
- [labelfontsize](/docs/d/graph-viz/dot-language/attributes/labelfontsize) - Font size of `headlabel` and `taillabel`.
- [labelhref](/docs/d/graph-viz/dot-language/attributes/labelhref) - Synonym for [labelURL](/docs/d/graph-viz/dot-language/attributes/label-url).
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [labeltarget](/docs/d/graph-viz/dot-language/attributes/labeltarget) - Browser window to open [labelURL](/docs/d/graph-viz/dot-language/attributes/label-url) links in.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [labeltooltip](/docs/d/graph-viz/dot-language/attributes/labeltooltip) - Tooltip annotation attached to label of an edge.
  For [cmap](https://www.graphviz.org/docs/outputs/cmap/), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [labelURL](/docs/d/graph-viz/dot-language/attributes/label-url) - If defined, `labelURL` is the link used for the label of an edge.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [layer](/docs/d/graph-viz/dot-language/attributes/layer) - Specifies layers in which the node, edge or cluster is present.
- [len](/docs/d/graph-viz/dot-language/attributes/len) - Preferred edge length, in inches.
  For [neato](https://www.graphviz.org/docs/layouts/neato.md), [fdp](https://www.graphviz.org/docs/layouts/fdp/) only.
- [lhead](/docs/d/graph-viz/dot-language/attributes/lhead) - Logical head of an edge.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [lp](/docs/d/graph-viz/dot-language/attributes/lp) - Label center position.
  For write only.
- [ltail](/docs/d/graph-viz/dot-language/attributes/ltail) - Logical tail of an edge.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [minlen](/docs/d/graph-viz/dot-language/attributes/minlen) - Minimum edge length (rank difference between head and tail).
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [nojustify](/docs/d/graph-viz/dot-language/attributes/nojustify) - Whether to justify multiline text vs the previous text line (rather than the side of the container).
- [penwidth](/docs/d/graph-viz/dot-language/attributes/penwidth) - Specifies the width of the pen, in points, used to draw lines and curves.
- [pos](/docs/d/graph-viz/dot-language/attributes/pos) - Position of node, or spline control points.
  For [neato](https://www.graphviz.org/docs/layouts/neato.md), [fdp](https://www.graphviz.org/docs/layouts/fdp/) only.
- [radius](/docs/d/graph-viz/dot-language/attributes/radius) - Radius of rounded corners on orthogonal edges.
- [samehead](/docs/d/graph-viz/dot-language/attributes/samehead) - Edges with the same head and the same `samehead` value are aimed at the same point on the head.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [sametail](/docs/d/graph-viz/dot-language/attributes/sametail) - Edges with the same tail and the same `sametail` value are aimed at the same point on the tail.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [showboxes](/docs/d/graph-viz/dot-language/attributes/showboxes) - Print guide boxes for debugging.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [style](/docs/d/graph-viz/dot-language/attributes/style) - Set style information for components of the graph.
- [tail_lp](/docs/d/graph-viz/dot-language/attributes/tail_lp) - Position of an edge's tail label, [in points](https://www.graphviz.org/doc/info/attrs.html#points).
  For write only.
- [tailclip](/docs/d/graph-viz/dot-language/attributes/tailclip) - If true, the tail of an edge is clipped to the boundary of the tail node.
- [tailhref](/docs/d/graph-viz/dot-language/attributes/tailhref) - Synonym for [tailURL](/docs/d/graph-viz/dot-language/attributes/tail-url).
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [taillabel](/docs/d/graph-viz/dot-language/attributes/taillabel) - Text label to be placed near tail of edge.
- [tailport](/docs/d/graph-viz/dot-language/attributes/tailport) - Indicates where on the tail node to attach the tail of the edge.
- [tailtarget](/docs/d/graph-viz/dot-language/attributes/tailtarget) - Browser window to use for the [tailURL](/docs/d/graph-viz/dot-language/attributes/tail-url) link.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [tailtooltip](/docs/d/graph-viz/dot-language/attributes/tailtooltip) - Tooltip annotation attached to the tail of an edge.
  For [cmap](https://www.graphviz.org/docs/outputs/cmap/), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [tailURL](/docs/d/graph-viz/dot-language/attributes/tail-url) - If defined, `tailURL` is output as part of the tail label of the edge.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [target](/docs/d/graph-viz/dot-language/attributes/target) - If the object has a [URL](/docs/d/graph-viz/dot-language/attributes/url), this attribute determines which window of the browser is used for the URL.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [tooltip](/docs/d/graph-viz/dot-language/attributes/tooltip) - Tooltip (mouse hover text) attached to the node, edge, cluster, or graph.
  For [cmap](https://www.graphviz.org/docs/outputs/cmap/), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [URL](/docs/d/graph-viz/dot-language/attributes/url) - Hyperlinks incorporated into device-dependent output.
  For map, [postscript](https://www.graphviz.org/docs/outputs/ps/), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [weight](/docs/d/graph-viz/dot-language/attributes/weight) - Weight of edge.
- [xlabel](/docs/d/graph-viz/dot-language/attributes/xlabel) - External label for a node or edge.
- [xlp](/docs/d/graph-viz/dot-language/attributes/xlp) - Position of an exterior label, [in points](https://www.graphviz.org/doc/info/attrs.html#points).
  For write only.
