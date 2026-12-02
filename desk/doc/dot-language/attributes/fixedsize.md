# fixedsize

Whether to use the specified width and height attributes to choose node size (rather than sizing to fit the node contents)

type: [bool](/docs/d/graph-viz/dot-language/attribute-types/bool) | [string](/docs/d/graph-viz/dot-language/attribute-types/string), default: `false`

If `false`, the size of a node is determined by smallest width and height needed to contain its label and image, if any, with a margin specified by the [margin](/docs/d/graph-viz/dot-language/attributes/margin) attribute.

The width and height must also be at least as large as the sizes specified by the [width](/docs/d/graph-viz/dot-language/attributes/width) and [height](/docs/d/graph-viz/dot-language/attributes/height) attributes, which specify the minimum values for these parameters.

If `true`, the node size is specified by the values of the [width](/docs/d/graph-viz/dot-language/attributes/width) and [height](/docs/d/graph-viz/dot-language/attributes/height) attributes only and is not expanded to contain the text label. There will be a warning if the label (with margin) cannot fit within these limits.

If the [fixedsize](/docs/d/graph-viz/dot-language/attributes/fixedsize) attribute is set to `shape`, the [width](/docs/d/graph-viz/dot-language/attributes/width) and [height](/docs/d/graph-viz/dot-language/attributes/height) attributes also determine the size of the node shape, but the label can be much larger. Both the label and shape sizes are used when avoiding node overlap, but all edges to the node ignore the label and only contact the node shape. No warning is given if the label is too large.

_Valid on:_

  * Nodes
