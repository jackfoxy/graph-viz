# _background

A string in the [`xdot` format](/docs/d/graph-viz/dot-language/attribute-types/xdot) specifying an arbitrary background

type: [xdot](/docs/d/graph-viz/dot-language/attribute-types/xdot), default: `<none>`

During rendering, the canvas is first filled as described in the
[`bgcolor` attribute](/docs/d/graph-viz/dot-language/attributes/bgcolor).

Then, if `_background` is defined, the graphics
operations described in the string are performed on the canvas.

See [`xdot` format](/docs/d/graph-viz/dot-language/attribute-types/xdot) page for more information.

Render a red square in the background

```
digraph G {
  _background="c 7 -#ff0000 p 4 4 4 36 4 36 36 4 36";
  a -> b
}
```

*Valid on:*

- Graphs
