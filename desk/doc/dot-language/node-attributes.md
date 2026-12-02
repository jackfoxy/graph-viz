# Node Attributes

Attributes you can set on graph nodes.

### Examples

* `node [style=filled]` — sets the default value of the node attribute [style](/docs/d/graph-viz/dot-language/attributes/style) to `filled`. Any node appearing after this inherits this value, unless it explicitly sets the `style` attribute.
* `n0 [fillcolor=red]` — creates node `n0` and sets its [fillcolor](/docs/d/graph-viz/dot-language/attributes/fillcolor) attribute to `red`. Other attributes are set to any previously specified default values for nodes.

---

### Attribute List

* [area](/docs/d/graph-viz/dot-language/attributes/area) – Indicates the preferred area for a node or empty cluster. For [patchwork](https://graphviz.org/docs/layouts/patchwork/) only.
* [class](/docs/d/graph-viz/dot-language/attributes/class) – Classnames to attach to the node, edge, graph, or cluster's SVG element. For [svg](https://graphviz.org/docs/outputs/svg.md) only.
* [color](/docs/d/graph-viz/dot-language/attributes/color) – Basic drawing color for graphics, not text.
* [colorscheme](/docs/d/graph-viz/dot-language/attributes/colorscheme) – A color scheme namespace: the context for interpreting color names.
* [comment](/docs/d/graph-viz/dot-language/attributes/comment) – Comments are inserted into output.
* [distortion](/docs/d/graph-viz/dot-language/attributes/distortion) – Distortion factor for [shape=polygon](https://www.google.com/search?q=https://graphviz.org/doc/info/shapes.html%23polygon).
* [fillcolor](/docs/d/graph-viz/dot-language/attributes/fillcolor) – Color used to fill the background of a node or cluster.
* [fixedsize](/docs/d/graph-viz/dot-language/attributes/fixedsize) – Whether to use the specified [width](/docs/d/graph-viz/dot-language/attributes/width) and [height](/docs/d/graph-viz/dot-language/attributes/height) attributes to choose node size (rather than sizing to fit the node contents).
* [fontcolor](/docs/d/graph-viz/dot-language/attributes/fontcolor) – Color used for text.
* [fontname](/docs/d/graph-viz/dot-language/attributes/fontname) – Font used for text.
* [fontsize](/docs/d/graph-viz/dot-language/attributes/fontsize) – Font size, in points, used for text.
* [gradientangle](/docs/d/graph-viz/dot-language/attributes/gradientangle) – If a gradient fill is being used, this determines the angle of the fill.
* [group](/docs/d/graph-viz/dot-language/attributes/group) – Name for a group of nodes, for bundling edges avoiding crossings. For [dot](https://graphviz.org/docs/layouts/dot/) only.
* [height](/docs/d/graph-viz/dot-language/attributes/height) – Height of node, in inches.
* [href](/docs/d/graph-viz/dot-language/attributes/href) – Synonym for [URL](/docs/d/graph-viz/dot-language/attributes/url). For [map](https://graphviz.org/docs/outputs/imap.md), [postscript](https://graphviz.org/docs/outputs/ps.md), [svg](https://graphviz.org/docs/outputs/svg.md) only.
* [id](/docs/d/graph-viz/dot-language/attributes/id) – Identifier for graph objects. For [map](https://graphviz.org/docs/outputs/imap.md), [postscript](https://graphviz.org/docs/outputs/ps.md), [svg](https://graphviz.org/docs/outputs/svg.md) only.
* [image](/docs/d/graph-viz/dot-language/attributes/image) – Gives the name of a file containing an image to be displayed inside a node.
* [imagepos](/docs/d/graph-viz/dot-language/attributes/imagepos) – Controls how an image is positioned within its containing node.
* [imagescale](/docs/d/graph-viz/dot-language/attributes/imagescale) – Controls how an image fills its containing node.
* [label](/docs/d/graph-viz/dot-language/attributes/label) – Text label attached to objects.
* [labelloc](/docs/d/graph-viz/dot-language/attributes/labelloc) – Vertical placement of labels for nodes, root graphs, and clusters.
* [layer](/docs/d/graph-viz/dot-language/attributes/layer) – Specifies layers in which the node, edge, or cluster is present.
* [margin](/docs/d/graph-viz/dot-language/attributes/margin) – For graphs, this sets x and y margins of canvas, in inches.
* [nojustify](/docs/d/graph-viz/dot-language/attributes/nojustify) – Whether to justify multiline text vs the previous text line (rather than the side of the container).
* [ordering](/docs/d/graph-viz/dot-language/attributes/ordering) – Constrains the left-to-right ordering of node edges. For [dot](https://graphviz.org/docs/layouts/dot/) only.
* [orientation](/docs/d/graph-viz/dot-language/attributes/orientation) – Node shape rotation angle, or graph orientation.
* [penwidth](/docs/d/graph-viz/dot-language/attributes/penwidth) – Specifies the width of the pen, in points, used to draw lines and curves.
* [peripheries](/docs/d/graph-viz/dot-language/attributes/peripheries) – Set number of peripheries used in polygonal shapes and cluster boundaries.
* [pin](/docs/d/graph-viz/dot-language/attributes/pin) – Keeps the node at the node's given input position. For [neato](https://graphviz.org/docs/layouts/neato/), [fdp](https://graphviz.org/docs/layouts/fdp/) only.
* [pos](/docs/d/graph-viz/dot-language/attributes/pos) – Position of node, or spline control points. For [neato](https://graphviz.org/docs/layouts/neato/), [fdp](https://graphviz.org/docs/layouts/fdp/) only.
* [rects](/docs/d/graph-viz/dot-language/attributes/rects) – Rectangles for fields of records, in points. Write only.
* [regular](/docs/d/graph-viz/dot-language/attributes/regular) – If `true`, force polygon to be regular.
* [root](/docs/d/graph-viz/dot-language/attributes/root) – Specifies nodes to be used as the center of the layout. For [twopi](https://graphviz.org/docs/layouts/twopi/), [circo](https://graphviz.org/docs/layouts/circo/) only.
* [samplepoints](/docs/d/graph-viz/dot-language/attributes/samplepoints) – Gives the number of points used for a circle/ellipse node.
* [shape](/docs/d/graph-viz/dot-language/attributes/shape) – Sets the shape of a node.
* [shapefile](/docs/d/graph-viz/dot-language/attributes/shapefile) – A file containing user-supplied node content.
* [showboxes](/docs/d/graph-viz/dot-language/attributes/showboxes) – Print guide boxes for debugging. For [dot](https://graphviz.org/docs/layouts/dot/) only.
* [sides](/docs/d/graph-viz/dot-language/attributes/sides) – Number of sides when [shape=polygon](https://www.google.com/search?q=https://graphviz.org/doc/info/shapes.html%23polygon).
* [skew](/docs/d/graph-viz/dot-language/attributes/skew) – Skew factor for [shape=polygon](https://www.google.com/search?q=https://graphviz.org/doc/info/shapes.html%23polygon).
* [sortv](/docs/d/graph-viz/dot-language/attributes/sortv) – Sort order of graph components for ordering [packmode](/docs/d/graph-viz/dot-language/attributes/packmode) packing.
* [style](/docs/d/graph-viz/dot-language/attributes/style) – Set style information for components of the graph.
* [target](/docs/d/graph-viz/dot-language/attributes/target) – If the object has a [URL](/docs/d/graph-viz/dot-language/attributes/url), this attribute determines which window of the browser is used for the URL. For [map](https://graphviz.org/docs/outputs/imap.md), [svg](https://graphviz.org/docs/outputs/svg.md) only.
* [tooltip](/docs/d/graph-viz/dot-language/attributes/tooltip) – Tooltip (mouse hover text) attached to the node, edge, cluster, or graph. For [cmap](https://graphviz.org/docs/outputs/imap.md), [svg](https://graphviz.org/docs/outputs/svg.md) only.
* [URL](/docs/d/graph-viz/dot-language/attributes/url) – Hyperlinks incorporated into device-dependent output. For [map](https://graphviz.org/docs/outputs/imap.md), [postscript](https://graphviz.org/docs/outputs/ps.md), [svg](https://graphviz.org/docs/outputs/svg.md) only.
* [vertices](/docs/d/graph-viz/dot-language/attributes/vertices) – Sets the coordinates of the vertices of the node's polygon, in inches. Write only.
* [width](/docs/d/graph-viz/dot-language/attributes/width) – Width of node, in inches.
* [xlabel](/docs/d/graph-viz/dot-language/attributes/xlabel) – External label for a node or edge.
* [xlp](/docs/d/graph-viz/dot-language/attributes/xlp) – Position of an exterior label, in points. Write only.
* [z](/docs/d/graph-viz/dot-language/attributes/z) – Z-coordinate value for 3D layouts and displays.