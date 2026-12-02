# headtarget

Browser window to use for the [headURL](/docs/d/graph-viz/dot-language/attributes/head-url) link

type: [escString](/docs/d/graph-viz/dot-language/attribute-types/esc-string), default: `<none>`

If the edge has a [headURL](/docs/d/graph-viz/dot-language/attributes/head-url), `headtarget` determines which window of the browser is used for the URL. Setting `headURL=_graphviz` will open a new window if the window doesn't already exist, or reuse the window if it does.

If undefined, the value of the [target](/docs/d/graph-viz/dot-language/attributes/target) is used.

_Valid on:_

  * Edges



**Note:**  map,[svg](/docs/outputs/svg/) only. _
