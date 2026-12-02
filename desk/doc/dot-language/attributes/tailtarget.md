# tailtarget

Browser window to use for the [tailURL](/docs/d/graph-viz/dot-language/attributes/tail-url) link

type: [escString](/docs/d/graph-viz/dot-language/attribute-types/esc-string), default: `<none>`

If the edge has a [tailURL](/docs/d/graph-viz/dot-language/attributes/tail-url), `tailtarget` determines which window of the browser is used for the URL.

Setting `tailtarget=_graphviz` will open a new window if it doesn't already exist, or reuse it if it does.

If undefined, the value of the [target](/docs/d/graph-viz/dot-language/attributes/target) is used.

_Valid on:_

  * Edges



**Note:**  map,[svg](/docs/outputs/svg/) only.
