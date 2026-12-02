# edgetarget

Browser window to use for the [edgeURL](/docs/d/graph-viz/dot-language/attributes/edge-url) link

type: [escString](/docs/d/graph-viz/dot-language/attribute-types/esc-string), default: `<none>`

If the edge has a [URL](/docs/d/graph-viz/dot-language/attributes/url) or [edgeURL](/docs/d/graph-viz/dot-language/attributes/edge-url) attribute, `edgetarget` determines which window of the browser is used for the URL attached to the non-label part of the edge.

Setting `edgetarget=_graphviz` will open a new window if it doesn't already exist, or reuse it if it does.

If undefined, the value of the [target](/docs/d/graph-viz/dot-language/attributes/target) is used instead.

_Valid on:_

  * Edges



**Note:**  map,[svg](/docs/outputs/svg/) only.
