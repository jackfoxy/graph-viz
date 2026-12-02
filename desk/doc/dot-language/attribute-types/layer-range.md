# layerRange

A list of layers defined by the [layers](/docs/d/graph-viz/dot-language/attributes/layers) attribute

It consists of a list of layer intervals separated by any collection of characters from the [layerlistsep](/docs/d/graph-viz/dot-language/attributes/layerlistsep) attribute. Each layer interval is specified as either a layerId or a layerId**s** layerId, where layerId = `"all"`, a decimal integer or a [layer](/docs/d/graph-viz/dot-language/attributes/layer) name. (An integer i corresponds to layer i, layers being numbered from 1.)

The string **s** consists of 1 or more separator characters specified by the [layersep](/docs/d/graph-viz/dot-language/attributes/layersep) attribute.

Thus, assuming the default values for [layersep](/docs/d/graph-viz/dot-language/attributes/layersep) and [layerlistsep](/docs/d/graph-viz/dot-language/attributes/layerlistsep), if `layers="a:b:c:d:e:f:g:h"`, the layerRange string `layers="a:b,d,f:all"` would denote the layers `a b d f g h`.

## Attributes

`layerRange` is a valid type for:

  * [layer](/docs/d/graph-viz/dot-language/attributes/layer)
  * [layerselect](/docs/d/graph-viz/dot-language/attributes/layerselect)
