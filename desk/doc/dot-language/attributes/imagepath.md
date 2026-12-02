# imagepath

A list of directories in which to look for image files

type: [string](/docs/d/graph-viz/dot-language/attribute-types/string), default: `""`

When specified by the [image](/docs/d/graph-viz/dot-language/attributes/image) attribute or using the `IMG` element in [HTML-like labels](/docs/d/graph-viz/dot-language/node-shapes#html).

`imagepath` should be a list of (absolute or relative) pathnames, each separated by a semicolon `;` (for Windows) or a colon `:` (all other OS).

The first directory in which a file of the given name is found will be used to load the image.

If `imagepath` is not set, relative pathnames for the image file will be interpreted with respect to the current working directory.

_Valid on:_

  * Graphs
