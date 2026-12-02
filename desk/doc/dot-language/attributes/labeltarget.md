# labeltarget

Browser window to open [labelURL](/docs/d/graph-viz/dot-language/attributes/label-url) links in

type: [escString](/docs/d/graph-viz/dot-language/attribute-types/esc-string), default: `<none>`

If the edge has a [URL](/docs/d/graph-viz/dot-language/attributes/url) or [labelURL](/docs/d/graph-viz/dot-language/attributes/label-url) attribute, this attribute determines which window of the browser is used for the URL attached to the label.

Setting `labeltarget=_graphviz` will open a new window if it doesn't already exist, or reuse it if it does.

If undefined, the value of the [target](/docs/d/graph-viz/dot-language/attributes/target) is used.

_Valid on:_

  * Edges



**Note:**  map,[svg](/docs/outputs/svg/) only. _
