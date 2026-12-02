# Graph Attributes

Attributes you can set on graphs

- [_background](/docs/d/graph-viz/dot-language/attributes/background) - A string in the [xdot` format](/docs/d/graph-viz/dot-language/attribute-types/xdot) specifying an arbitrary background.
- [bb](/docs/d/graph-viz/dot-language/attributes/bb) - Bounding box of drawing in points.
  For write only.
- [beautify](/docs/d/graph-viz/dot-language/attributes/beautify) - Whether to draw leaf nodes uniformly in a circle around the root node in sfdp.
  For [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [bgcolor](/docs/d/graph-viz/dot-language/attributes/bgcolor) - Canvas background color.
- [center](/docs/d/graph-viz/dot-language/attributes/center) - Whether to center the drawing in the output canvas.
- [charset](/docs/d/graph-viz/dot-language/attributes/charset) - Character encoding used when interpreting string input as a text label.
- [class](/docs/d/graph-viz/dot-language/attributes/class) - Classnames to attach to the node, edge, graph, or cluster's SVG element.
  For [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [clusterrank](/docs/d/graph-viz/dot-language/attributes/clusterrank) - Mode used for handling clusters.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [colorscheme](/docs/d/graph-viz/dot-language/attributes/colorscheme) - A color scheme namespace: the context for interpreting color names.
- [comment](/docs/d/graph-viz/dot-language/attributes/comment) - Comments are inserted into output.
- [compound](/docs/d/graph-viz/dot-language/attributes/compound) - If true, allow edges between clusters.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [concentrate](/docs/d/graph-viz/dot-language/attributes/concentrate) - If true, use edge concentrators.
- [Damping](/docs/d/graph-viz/dot-language/attributes/damping) - Factor damping force motions.
  For [neato](https://www.graphviz.org/docs/layouts/neato/) only.
- [defaultdist](/docs/d/graph-viz/dot-language/attributes/defaultdist) - The distance between nodes in separate connected components.
  For [neato](https://www.graphviz.org/docs/layouts/neato/) only.
- [dim](/docs/d/graph-viz/dot-language/attributes/dim) - Set the number of dimensions used for the layout.
  For [neato](https://www.graphviz.org/docs/layouts/neato/), [fdp](https://www.graphviz.org/docs/layouts/fdp/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [dimen](/docs/d/graph-viz/dot-language/attributes/dimen) - Set the number of dimensions used for rendering.
  For [neato](https://www.graphviz.org/docs/layouts/neato/), [fdp](https://www.graphviz.org/docs/layouts/fdp/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [diredgeconstraints](/docs/d/graph-viz/dot-language/attributes/diredgeconstraints) - Whether to constrain most edges to point downwards.
  For [neato](https://www.graphviz.org/docs/layouts/neato/) only.
- [dpi](/docs/d/graph-viz/dot-language/attributes/dpi) - Specifies the expected number of pixels per inch on a display device.
  For bitmap output, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [epsilon](/docs/d/graph-viz/dot-language/attributes/epsilon) - Terminating condition.
  For [neato](https://www.graphviz.org/docs/layouts/neato/) only.
- [esep](/docs/d/graph-viz/dot-language/attributes/esep) - Margin used around polygons for purposes of spline edge routing.
  For [neato](https://www.graphviz.org/docs/layouts/neato/), [fdp](https://www.graphviz.org/docs/layouts/fdp/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/), osage, [circo](https://www.graphviz.org/docs/layouts/circo/), [twopi](https://www.graphviz.org/docs/layouts/twopi/) only.
- [fontcolor](/docs/d/graph-viz/dot-language/attributes/fontcolor) - Color used for text.
- [fontname](/docs/d/graph-viz/dot-language/attributes/fontname) - Font used for text.
- [fontnames](/docs/d/graph-viz/dot-language/attributes/fontnames) - Allows user control of how basic fontnames are represented in SVG output.
  For [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [fontpath](/docs/d/graph-viz/dot-language/attributes/fontpath) - Directory list used by [libgd](https://libgd.github.io.md) to search for bitmap fonts.
- [fontsize](/docs/d/graph-viz/dot-language/attributes/fontsize) - Font size, [in points](https://www.graphviz.org/doc/info/attrs.html#points), used for text.
- [forcelabels](/docs/d/graph-viz/dot-language/attributes/forcelabels) - Whether to force placement of all [xlabels](/docs/d/graph-viz/dot-language/attributes/xlabel), even if overlapping.
- [gradientangle](/docs/d/graph-viz/dot-language/attributes/gradientangle) - If a gradient fill is being used, this determines the angle of the fill.
- [href](/docs/d/graph-viz/dot-language/attributes/href) - Synonym for [URL](/docs/d/graph-viz/dot-language/attributes/url).
  For map, [postscript](https://www.graphviz.org/docs/outputs/ps.md), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [id](/docs/d/graph-viz/dot-language/attributes/id) - Identifier for graph objects.
  For map, [postscript](https://www.graphviz.org/docs/outputs/ps.md), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [imagepath](/docs/d/graph-viz/dot-language/attributes/imagepath) - A list of directories in which to look for image files.
- [inputscale](/docs/d/graph-viz/dot-language/attributes/inputscale) - Scales the input [positions](/docs/d/graph-viz/dot-language/attributes/pos) to convert between length units.
  For [neato](https://www.graphviz.org/docs/layouts/neato/), [fdp](https://www.graphviz.org/docs/layouts/fdp/) only.
- [K](/docs/d/graph-viz/dot-language/attributes/k) - Spring constant used in virtual physical model.
  For [fdp](https://www.graphviz.org/docs/layouts/fdp/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [label](/docs/d/graph-viz/dot-language/attributes/label) - Text label attached to objects.
- [label_scheme](/docs/d/graph-viz/dot-language/attributes/label_scheme) - Whether to treat a node whose name has the form `|edgelabel|*` as a special node representing an edge label.
  For [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [labeljust](/docs/d/graph-viz/dot-language/attributes/labeljust) - Justification for graph & cluster labels.
- [labelloc](/docs/d/graph-viz/dot-language/attributes/labelloc) - Vertical placement of labels for nodes, root graphs and clusters.
- [landscape](/docs/d/graph-viz/dot-language/attributes/landscape) - If true, the graph is rendered in landscape mode.
- [layerlistsep](/docs/d/graph-viz/dot-language/attributes/layerlistsep) - The separator characters used to split attributes of type [layerRange](/docs/d/graph-viz/dot-language/attribute-types/layer-range) into a list of ranges.
- [layers](/docs/d/graph-viz/dot-language/attributes/layers) - A linearly ordered list of layer names attached to the graph.
- [layerselect](/docs/d/graph-viz/dot-language/attributes/layerselect) - Selects a list of layers to be emitted.
- [layersep](/docs/d/graph-viz/dot-language/attributes/layersep) - The separator characters for splitting the [layers](/docs/d/graph-viz/dot-language/attributes/layers) attribute into a list of layer names.
- [layout](/docs/d/graph-viz/dot-language/attributes/layout) - Which [layout engine](https://www.graphviz.org/docs/layouts/) to use.
- [levels](/docs/d/graph-viz/dot-language/attributes/levels) - Number of levels allowed in the multilevel scheme.
  For [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [levelsgap](/docs/d/graph-viz/dot-language/attributes/levelsgap) - strictness of neato level constraints.
  For [neato](https://www.graphviz.org/docs/layouts/neato/) only.
- [lheight](/docs/d/graph-viz/dot-language/attributes/lheight) - Height of graph or cluster label, in inches.
  For write only.
- [linelength](/docs/d/graph-viz/dot-language/attributes/linelength) - How long strings should get before overflowing to next line, for text output.
- [lp](/docs/d/graph-viz/dot-language/attributes/lp) - Label center position.
  For write only.
- [lwidth](/docs/d/graph-viz/dot-language/attributes/lwidth) - Width of graph or cluster label, in inches.
  For write only.
- [margin](/docs/d/graph-viz/dot-language/attributes/margin) - For graphs, this sets x and y margins of canvas, in inches.
- [maxiter](/docs/d/graph-viz/dot-language/attributes/maxiter) - Sets the number of iterations used.
  For [neato](https://www.graphviz.org/docs/layouts/neato/), [fdp](https://www.graphviz.org/docs/layouts/fdp/) only.
- [mclimit](/docs/d/graph-viz/dot-language/attributes/mclimit) - Scale factor for mincross (mc) edge crossing minimizer parameters.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [mindist](/docs/d/graph-viz/dot-language/attributes/mindist) - Specifies the minimum separation between all nodes.
  For [circo](https://www.graphviz.org/docs/layouts/circo/) only.
- [mode](/docs/d/graph-viz/dot-language/attributes/mode) - Technique for optimizing the layout.
  For [neato](https://www.graphviz.org/docs/layouts/neato/) only.
- [model](/docs/d/graph-viz/dot-language/attributes/model) - Specifies how the distance matrix is computed for the input graph.
  For [neato](https://www.graphviz.org/docs/layouts/neato/) only.
- [newrank](/docs/d/graph-viz/dot-language/attributes/newrank) - Whether to use a single global ranking, ignoring clusters.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [nodesep](/docs/d/graph-viz/dot-language/attributes/nodesep) - In `dot`, `nodesep` specifies the minimum space between two adjacent nodes in the same rank, in inches.
- [nojustify](/docs/d/graph-viz/dot-language/attributes/nojustify) - Whether to justify multiline text vs the previous text line (rather than the side of the container).
- [normalize](/docs/d/graph-viz/dot-language/attributes/normalize) - normalizes coordinates of final layout.
  For [neato](https://www.graphviz.org/docs/layouts/neato/), [fdp](https://www.graphviz.org/docs/layouts/fdp/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/), [twopi](https://www.graphviz.org/docs/layouts/twopi/), [circo](https://www.graphviz.org/docs/layouts/circo/) only.
- [notranslate](/docs/d/graph-viz/dot-language/attributes/notranslate) - Whether to avoid translating layout to the origin point.
  For [neato](https://www.graphviz.org/docs/layouts/neato/) only.
- [nslimit](/docs/d/graph-viz/dot-language/attributes/nslimit) - Sets number of iterations in network simplex applications.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [nslimit1](/docs/d/graph-viz/dot-language/attributes/nslimit1) - Sets number of iterations in network simplex applications.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [oneblock](/docs/d/graph-viz/dot-language/attributes/oneblock) - Whether to draw circo graphs around one circle.
  For [circo](https://www.graphviz.org/docs/layouts/circo/) only.
- [ordering](/docs/d/graph-viz/dot-language/attributes/ordering) - Constrains the left-to-right ordering of node edges.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [orientation](/docs/d/graph-viz/dot-language/attributes/orientation) - node shape rotation angle, or graph orientation.
- [outputorder](/docs/d/graph-viz/dot-language/attributes/outputorder) - Specify order in which nodes and edges are drawn.
- [overlap](/docs/d/graph-viz/dot-language/attributes/overlap) - Determines if and how node overlaps should be removed.
  For [fdp](https://www.graphviz.org/docs/layouts/fdp/), [neato](https://www.graphviz.org/docs/layouts/neato/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/), [circo](https://www.graphviz.org/docs/layouts/circo/), [twopi](https://www.graphviz.org/docs/layouts/twopi/) only.
- [overlap_scaling](/docs/d/graph-viz/dot-language/attributes/overlap_scaling) - Scale layout by factor, to reduce node overlap.
  For [prism](/docs/d/graph-viz/dot-language/attributes/overlap), [neato](https://www.graphviz.org/docs/layouts/neato/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/), [fdp](https://www.graphviz.org/docs/layouts/fdp/), [circo](https://www.graphviz.org/docs/layouts/circo/), [twopi](https://www.graphviz.org/docs/layouts/twopi/) only.
- [overlap_shrink](/docs/d/graph-viz/dot-language/attributes/overlap_shrink) - Whether the overlap removal algorithm should perform a compression pass to reduce the size of the layout.
  For [prism](/docs/d/graph-viz/dot-language/attributes/overlap) only.
- [pack](/docs/d/graph-viz/dot-language/attributes/pack) - Whether each connected component of the graph should be laid out separately, and then the graphs packed together.
- [packmode](/docs/d/graph-viz/dot-language/attributes/packmode) - How connected components should be packed.
- [pad](/docs/d/graph-viz/dot-language/attributes/pad) - Inches to extend the drawing area around the minimal area needed to draw the graph.
- [page](/docs/d/graph-viz/dot-language/attributes/page) - Width and height of output pages, in inches.
- [pagedir](/docs/d/graph-viz/dot-language/attributes/pagedir) - The order in which pages are emitted.
- [quadtree](/docs/d/graph-viz/dot-language/attributes/quadtree) - Quadtree scheme to use.
  For [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [quantum](/docs/d/graph-viz/dot-language/attributes/quantum) - If `quantum > 0.0`, node label dimensions will be rounded to integral multiples of the quantum.
- [rankdir](/docs/d/graph-viz/dot-language/attributes/rankdir) - Sets direction of graph layout.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [ranksep](/docs/d/graph-viz/dot-language/attributes/ranksep) - Specifies separation between ranks.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md), [twopi](https://www.graphviz.org/docs/layouts/twopi/) only.
- [ratio](/docs/d/graph-viz/dot-language/attributes/ratio) - Sets the aspect ratio (drawing height/drawing width) for the drawing.
- [remincross](/docs/d/graph-viz/dot-language/attributes/remincross) - If there are multiple clusters, whether to run edge crossing minimization a second time.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [repulsiveforce](/docs/d/graph-viz/dot-language/attributes/repulsiveforce) - The power of the repulsive force used in an extended Fruchterman-Reingold.
  For [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [resolution](/docs/d/graph-viz/dot-language/attributes/resolution) - Synonym for [dpi](/docs/d/graph-viz/dot-language/attributes/dpi).
  For bitmap output, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [root](/docs/d/graph-viz/dot-language/attributes/root) - Specifies nodes to be used as the center of the layout.
  For [twopi](https://www.graphviz.org/docs/layouts/twopi/), [circo](https://www.graphviz.org/docs/layouts/circo/) only.
- [rotate](/docs/d/graph-viz/dot-language/attributes/rotate) - If `rotate=90`, sets drawing orientation to landscape.
- [rotation](/docs/d/graph-viz/dot-language/attributes/rotation) - Rotates the final layout counter-clockwise by the specified number of degrees.
  For [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [scale](/docs/d/graph-viz/dot-language/attributes/scale) - Scales layout by the given factor after the initial layout.
  For [neato](https://www.graphviz.org/docs/layouts/neato/), [twopi](https://www.graphviz.org/docs/layouts/twopi/) only.
- [searchsize](/docs/d/graph-viz/dot-language/attributes/searchsize) - During network simplex, the maximum number of edges with negative cut values to search when looking for an edge with minimum cut value.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [sep](/docs/d/graph-viz/dot-language/attributes/sep) - Margin to leave around nodes when removing node overlap.
  For [fdp](https://www.graphviz.org/docs/layouts/fdp/), [neato](https://www.graphviz.org/docs/layouts/neato/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/), osage, [circo](https://www.graphviz.org/docs/layouts/circo/), [twopi](https://www.graphviz.org/docs/layouts/twopi/) only.
- [showboxes](/docs/d/graph-viz/dot-language/attributes/showboxes) - Print guide boxes for debugging.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [size](/docs/d/graph-viz/dot-language/attributes/size) - Maximum width and height of drawing, in inches.
- [smoothing](/docs/d/graph-viz/dot-language/attributes/smoothing) - Specifies a post-processing step used to smooth out an uneven distribution of nodes.
  For [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [sortv](/docs/d/graph-viz/dot-language/attributes/sortv) - Sort order of graph components for ordering [packmode](/docs/d/graph-viz/dot-language/attributes/packmode) packing.
- [splines](/docs/d/graph-viz/dot-language/attributes/splines) - Controls how, and if, edges are represented.
- [start](/docs/d/graph-viz/dot-language/attributes/start) - Parameter used to determine the initial layout of nodes.
  For [neato](https://www.graphviz.org/docs/layouts/neato/), [fdp](https://www.graphviz.org/docs/layouts/fdp/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/) only.
- [style](/docs/d/graph-viz/dot-language/attributes/style) - Set style information for components of the graph.
- [stylesheet](/docs/d/graph-viz/dot-language/attributes/stylesheet) - A URL or pathname specifying an XML style sheet, used in SVG output.
  For [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [target](/docs/d/graph-viz/dot-language/attributes/target) - If the object has a [URL](/docs/d/graph-viz/dot-language/attributes/url), this attribute determines which window of the browser is used for the URL.
  For map, [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [TBbalance](/docs/d/graph-viz/dot-language/attributes/t-bbalance) - Which [rank](/docs/d/graph-viz/dot-language/attributes/rank) to move floating (loose) nodes to.
  For [dot](https://www.graphviz.org/docs/layouts/dot.md) only.
- [tooltip](/docs/d/graph-viz/dot-language/attributes/tooltip) - Tooltip (mouse hover text) attached to the node, edge, cluster, or graph.
  For [cmap](https://www.graphviz.org/docs/outputs/cmap.md), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [truecolor](/docs/d/graph-viz/dot-language/attributes/truecolor) - Whether internal bitmap rendering relies on a truecolor color model or uses.
  For bitmap output only.
- [URL](/docs/d/graph-viz/dot-language/attributes/url) - Hyperlinks incorporated into device-dependent output.
  For map, [postscript](https://www.graphviz.org/docs/outputs/ps.md), [svg](https://www.graphviz.org/docs/outputs/svg/) only.
- [viewport](/docs/d/graph-viz/dot-language/attributes/viewport) - Clipping window on final drawing.
- [voro_margin](/docs/d/graph-viz/dot-language/attributes/voro_margin) - Tuning margin of Voronoi technique.
  For [neato](https://www.graphviz.org/docs/layouts/neato/), [fdp](https://www.graphviz.org/docs/layouts/fdp/), [sfdp](https://www.graphviz.org/docs/layouts/sfdp/), [twopi](https://www.graphviz.org/docs/layouts/twopi/), [circo](https://www.graphviz.org/docs/layouts/circo/) only.
- [xdotversion](/docs/d/graph-viz/dot-language/attributes/xdotversion) - Determines the version of `xdot` used in output.
  For [xdot](https://www.graphviz.org/docs/outputs/canon/) only.
