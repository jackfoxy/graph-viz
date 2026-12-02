# escString

String with backslashed escape sequences

A [string](/docs/d/graph-viz/dot-language/attribute-types/string) allowing escape sequences which are replaced according to the context. For node attributes, the substring `\N` is replaced by the name of the node, and the substring `\G` by the name of the graph. For graph or cluster attributes, the substring `\G` is replaced by the name of the graph or cluster. For edge attributes, the substring `\E` is replaced by the name of the edge, the substring `\G` is replaced by the name of the graph or cluster, and the substrings `\T` and `\H` by the names of the tail and head nodes, respectively. The name of an edge is the string formed from the name of the tail node, the appropriate edge operator (`--` or `->`) and the name of the head node. In all cases, the substring `\L` is replaced by the object's label attribute.

In addition, if the associated attribute is [label](/docs/d/graph-viz/dot-language/attributes/label), [headlabel](/docs/d/graph-viz/dot-language/attributes/headlabel) or [taillabel](/docs/d/graph-viz/dot-language/attributes/taillabel), the escape sequences `\n`, `\l` and `\r` divide the label into lines, centered, left-justified, and right-justified, respectively.

Obviously, one can use `\\` to get a single backslash. A backslash appearing before any character not listed above is ignored.

## Attributes

`escString` is a valid type for:

  * [edgehref](/docs/d/graph-viz/dot-language/attributes/edgehref)
  * [edgetarget](/docs/d/graph-viz/dot-language/attributes/edgetarget)
  * [edgetooltip](/docs/d/graph-viz/dot-language/attributes/edgetooltip)
  * [edgeURL](/docs/d/graph-viz/dot-language/attributes/edge-url)
  * [headhref](/docs/d/graph-viz/dot-language/attributes/headhref)
  * [headtarget](/docs/d/graph-viz/dot-language/attributes/headtarget)
  * [headtooltip](/docs/d/graph-viz/dot-language/attributes/headtooltip)
  * [headURL](/docs/d/graph-viz/dot-language/attributes/head-url)
  * [href](/docs/d/graph-viz/dot-language/attributes/href)
  * [id](/docs/d/graph-viz/dot-language/attributes/id)
  * [labelhref](/docs/d/graph-viz/dot-language/attributes/labelhref)
  * [labeltarget](/docs/d/graph-viz/dot-language/attributes/labeltarget)
  * [labeltooltip](/docs/d/graph-viz/dot-language/attributes/labeltooltip)
  * [labelURL](/docs/d/graph-viz/dot-language/attributes/label-url)
  * [tailhref](/docs/d/graph-viz/dot-language/attributes/tailhref)
  * [tailtarget](/docs/d/graph-viz/dot-language/attributes/tailtarget)
  * [tailtooltip](/docs/d/graph-viz/dot-language/attributes/tailtooltip)
  * [tailURL](/docs/d/graph-viz/dot-language/attributes/tail-url)
  * [target](/docs/d/graph-viz/dot-language/attributes/target)
  * [tooltip](/docs/d/graph-viz/dot-language/attributes/tooltip)
  * [URL](/docs/d/graph-viz/dot-language/attributes/url)
