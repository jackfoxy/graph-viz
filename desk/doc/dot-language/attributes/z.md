# z

Z-coordinate value for 3D layouts and displays

type: [double](/docs/d/graph-viz/dot-language/attribute-types/double), default: `0.0`

**Deprecated:** Use [pos](/docs/d/graph-viz/dot-language/attributes/pos) attribute, along with [dimen](/docs/d/graph-viz/dot-language/attributes/dimen) and/or [dim](/docs/d/graph-viz/dot-language/attributes/dim) to specify dimensions.

If the graph has [dim](/docs/d/graph-viz/dot-language/attributes/dim) set to 3 (or more), neato will use a node's `z` value for the z coordinate of its initial position if its [pos](/docs/d/graph-viz/dot-language/attributes/pos) attribute is also defined.

Even if no `z` values are specified in the input, it is necessary to declare a `z` attribute for nodes, e.g, using `node[z=""]` in order to get z values on output. Thus, setting `[dim](/docs/d/graph-viz/dot-language/attributes/dim)=3` but not declaring `z` will cause `neato -Tvrml` to layout the graph in 3D but project the layout onto the xy-plane for the rendering. If the `z` attribute is declared, the final rendering will be in 3D.

_Valid on:_

  * Nodes
