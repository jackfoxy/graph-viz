::  Browser assets and JSON conversion for %graph-viz-web.
::
/-  gviz, urui
/+  shell=urui-shell, ucss=urui-css, uace=urui-ace
/+  ucfg=urui-config, ujs=urui-js, ufiles=urui-files
|%
::
++  config
  ::  Documents and files are urui's store module: `++files` below.
  ::  The session record changed shape with it, so version 2 ignores a
  ::  version 1 record rather than misreading it.
  ^-  app-config:urui
  :*  :*  name=%graph-viz
          title='Graph Viz'
          base='/apps/graph-viz'
          storage-key='graph-viz.session.v1'
          storage-version=2
      ==
      :*  render-debounce=350
          save-debounce=150
          min-explorer=180
          divider=10
          pane-min=25
          pane-max=70
          max-source=262.144
      ==
      slots
      shortcuts
      :~  [%ready 'Ready']
          [%loading 'Loading']
          [%empty 'Empty']
          [%disconnected 'Disconnected']
      ==
      docs-root=`'/docs/d/graph-viz/'
      ace-spec
      layout=%columns
      collapse=|
      files=`files
      :~  ['fullscreen-svg-exit' 'Return SVG to preview panel']
          ['dot-copy' 'Copy DOT to clipboard']
          ['svg-copy' 'Copy SVG to clipboard']
      ==
  ==
::
++  files
  ::  DOT is stored as %txt and labelled `.dot`; a rendered SVG previews
  ::  through graph-viz's own previewer, registered in `++app-js`.
  ^-  files:urui
  :*  url='/apps/graph-viz/files'
      :~  :*  name=%dot
              noun='DOT'
              untitled='Untitled'
              starter=starter-dot
              roots=~[[~ ~[%txt] `%dot &]]
              preview=~
              actions=~[%open %save %save-as %copy %ref]
              refs=&
              share=`['dot' 12.288 16.384]
              kinds=~
              modes=~
              live=|
          ==
          :*  name=%svg
              noun='SVG'
              untitled='Preview'
              starter=''
              roots=~[[~ ~[%svg] ~ &]]
              preview=`%preview
              actions=~[%open %save %save-as %copy %ref]
              refs=&
              share=~
              kinds=~
              modes=~
              live=|
          ==
      ==
      ~[[%dot-files %dot ~] [%svg-files %svg ~]]
  ==
::
++  starter-dot
  ::  The flowchart template, a new DOT tab's text.
  ^-  @t
  %-  of-wain:format
  :~  'digraph flow {'
      '  rankdir=LR'
      '  node [shape=box]'
      '  Start -> Plan -> Build -> Done'
      '}'
  ==
::
++  file-policy
  ^-  policy:ufiles
  (make-policy:ufiles files /data/graph-viz |)
::
++  slots
  ^-  (list slot:urui)
  :~  ['paneBands' %urui %record ~]
      ['paneWidth' %urui %scalar ~]
      ['explorerWidth' %urui %scalar ~]
      ['explorerOpen' %urui %scalar ~]
      ['explorerView' %urui %scalar ~]
      ['explorerOrder' %urui %scalar ~]
      ['docsTabs' %urui %tabs ~]
      ['nextDocs' %urui %next ~]
      ['refTabs' %urui %tabs ~]
      ['nextRef' %urui %next ~]
      ['dotTabs' %urui %tabs `%dot]
      ['activeDotTabId' %urui %active `%dot]
      ['nextDotTab' %urui %next `%dot]
      ['svgTabs' %urui %tabs `%svg]
      ['activeSvgTabId' %urui %active `%svg]
      ['nextSvgTab' %urui %next `%svg]
      ['view' %app %record ~]
      ['preferences.theme' %urui %scalar ~]
      ['preferences.layout' %urui %scalar ~]
      ['preferences.keybindings' %urui %scalar ~]
      ['paneHeight' %urui %scalar ~]
      ['preferences.autoRender' %app %scalar ~]
      ['fileTrees' %urui %record ~]
  ==
::
++  shortcuts
  ::  The same seven chords as before, now carrying what they cost.
  ::
  ::  F1 and F2 displace Ace's command palette and fold widget, which
  ::  stay reachable at Ctrl-, and Alt-F2.  Ctrl-Enter is Ace's
  ::  fullscreen in the upstream table, but the pinned standalone
  ::  bundle ships no such command, so nothing is displaced in
  ::  practice -- recorded as an override because the table says so.
  ::  No Save As chord: Ctrl-Shift-S is Save SVG here, and Ctrl-Alt-S
  ::  is Ace's Sort lines.  Save As stays button-only, which is the one
  ::  place in the cross-app table where a sensible chord is taken.
  ::
  ::  Ctrl-1 keeps Reset and Ctrl-Shift-0 joins it: Chromium delivers
  ::  Ctrl-1 to the page and honours preventDefault, and it is reported
  ::  working in Brave, but Ctrl-1..8 are the browser's tab switches
  ::  and the alias costs one row.
  ^-  (list shortcut:urui)
  :~  ['F1' 'help' %always %override `'Help']
      ['F2' 'settings' %always %override `'Settings']
      ['Ctrl-Enter' 'render' %always %override `'Render now']
      ['Ctrl-S' 'save:dot' %always %free `'Save the DOT source']
      ['Ctrl-Shift-S' 'save:svg' %always %free `'Save the SVG']
      ['Alt-O' 'open:dot' %no-editor %free `'Open a saved DOT file']
      ['Alt-C' 'copy:dot' %no-editor %free `'Copy the DOT source']
      ['Ctrl-Alt-V' 'display:svg' %no-editor %free `'SVG source or preview']
      ['Ctrl-0' 'fit-view' %preview %free `'Fit the graph']
      ['Ctrl-1' 'reset-view' %preview %free `'Reset the view']
      ['Ctrl-Shift-0' 'reset-view' %preview %free `'Reset the view']
  ==
::
++  ace-spec
  ^-  ace-spec:urui
  :*  base='/apps/graph-viz/ace'
      global='graphVizAceAssets'
      version='1.44.0'
      mode='ace/mode/dot'
      light='ace/theme/github'
      dark='ace/theme/monokai'
      :~  'ace/ext/beautify'  'ace/ext/prompt'
          'ace/ext/searchbox'  'ace/ext/settings_menu'
      ==
      use-worker=|
  ==
::
++  page
  |=  our=@p
  ^-  @t
  (crip (en-xml:html (build:shell (spec our))))
::
++  spec
  |=  our=@p
  ^-  shell-spec:urui
  :*  config
      brand
      toolbar
      [(reference-pane our) editor-pane result-pane]
      help
      dialogs=~
      styles=~[css]
      :~  '/apps/graph-viz/ace/ace.js'
          '/apps/graph-viz/ace/graph-viz-config.js'
          '/apps/graph-viz/ace/mode-dot.js'
          '/apps/graph-viz/ace/theme-github.js'
          '/apps/graph-viz/ace/ext-beautify.js'
          '/apps/graph-viz/app.js'
      ==
      head=~[favicon]
      settings
  ==
::
++  favicon
  ^-  manx
  ;link(rel "icon", type "image/x-icon", href "/apps/graph-viz/favicon.ico");
::
++  pinned
  ::  A band the user cannot hide: no reveal key, so no toggle.
  |=  [name=@tas item=band-item:urui]
  ^-  band:urui
  [name [key=~ open=& label=''] item]
::
++  reference-pane
  ::  The explorer, read-only.  Its %views level seeds the strip with the
  ::  two file trees and the runtime appends documentation and reference
  ::  tabs to it; `permanent-views` used to say this from $app-config.
  |=  our=@p
  ^-  pane:urui
  :*  role=%reference
      id='explorer-pane'
      label='Graph Viz explorer'
      mode=%read-only
      kind=~
      :~  (pinned %ship [%label (scot %p our)])
          (pinned %tabs [%tabs ~[reference-level]])
          (pinned %body [%panel 'explorer-body' ~ ~])
      ==
  ==
::
++  reference-level
  ^-  tab-level:urui
  :*  name=%view
      label='Graph Viz explorer'
      source=%views
      kind=~
      :~  [%dot-files 'DOT Files']
          [%svg-files 'SVG Files']
      ==
      add=~
      close=|
      reorder=&
  ==
::
++  editor-pane
  ^-  pane:urui
  :*  role=%editor
      id='editor-pane'
      label='DOT editor'
      mode=%read-write
      kind=`%dot
      :~  (pinned %head [%heading `'DOT source' `'source-status' ~])
          (pinned %controls [%controls editor-controls])
          (pinned %tabs [%tabs ~[editor-level]])
          (pinned %tools [%controls visual-tools])
          (pinned %body [%panel 'editor-body' `dot-host ~])
      ==
  ==
::
++  editor-level
  ::  `add` is declared here now, not hooked from javascript.
  ^-  tab-level:urui
  :*  name=%document
      label='Open DOT documents'
      source=%documents
      kind=`%dot
      fixed=~
      add=`'Add empty DOT tab'
      close=&
      reorder=&
  ==
::
++  result-pane
  ^-  pane:urui
  :*  role=%result
      id='preview-pane'
      label='SVG preview'
      mode=%read-write
      kind=`%svg
      :~  (pinned %head [%heading `'Preview' `'render-status' ~])
          (pinned %controls [%controls result-controls])
          (pinned %tabs [%tabs ~[result-level]])
          (pinned %body [%panel 'preview-body' `svg-host result-body])
      ==
  ==
::
++  result-level
  ::  No `+`: an SVG tab is produced by rendering a DOT tab, never by
  ::  the user asking for an empty one.
  ^-  tab-level:urui
  :*  name=%document
      label='Open SVG documents'
      source=%documents
      kind=`%svg
      fixed=~
      add=~
      close=&
      reorder=&
  ==
::
++  brand
  ^-  marl
  :~  ;div.brand
        ;h1: Graph Viz
      ==
  ==
::
++  toolbar
  ^-  marl
  ::  No theme control: urui's settings modal owns it.  Place its
  ::  button here beside Help; the runtime badges both from the chord
  ::  table, so neither has to name its own key.
  :~  ;nav.toolbar(aria-label "Graph controls")
        ;+  settings-button:shell
        ;+  help-button:shell
      ==
  ==
::
++  editor-controls
  ^-  marl
  :~  ;div.file-actions(aria-label "DOT file controls")
        ;select#template
          =title       "Insert starter template"
          =aria-label  "Starter template"
          ;option(value "", disabled "", hidden ""): Select template…
          ;option(value "flowchart"): Flowchart
          ;option(value "strict-digraph"): Strict digraph
          ;option(value "state-machine"): State machine
          ;option(value "dependencies"): Dependencies
          ;option(value "clusters"): Clusters
        ==
      ==
  ==
::
++  settings
  ::  graph-viz's own preferences, spliced into urui's Settings modal
  ::  after urui's.  The runtime binds and persists `#auto-render`
  ::  itself, through the `preferences.autoRender` slot.
  ^-  marl
  :~  ;label.settings-field.preference.source-auto-render
        ;input#auto-render(type "checkbox", checked "");
        ;span: Auto-render
      ==
  ==
::
++  visual-tools
  ::  Adding nodes and edges, a band above the DOT editor.
  ^-  marl
  :~  ;div.visual-tools(aria-label "Visual editing tools")
        ;label.control
          ;span: Node name
          ;input#new-node-name(type "text", placeholder "new_node");
        ==
        ;label.control
          ;span: Category
          ;select#new-node-category
            ;option(value "basic-shapes"): Basic shapes
            ;option(value "basic-symbols"): Basic symbols
            ;option(value "special-shapes"): Special shapes
            ;option(value "gene-expression-symbols"): Gene expression symbols
            ;option(value "dna-construction-symbols"): DNA construction symbols
            ;option(value "other-shapes"): Other shapes
          ==
        ==
        ;label.control
          ;span: Shape
          ;select#new-node-shape;
        ==
        ;button#add-node(type "button"): Add node
        ;button#draw-edge
          =type      "button"
          =disabled  ""
          =title     "Shift-click two nodes, then draw an edge"
          ;span: Draw edge
        ==
      ==
  ==
::
++  dot-host
  ::  urui mounts the DOT editor here, labelled by the pane heading.
  ^-  editor:urui
  ['dot' 'DOT source editor' '']
::
++  svg-host
  ::  urui mounts the SVG source editor here; the preview replaces it.
  ^-  editor:urui
  ['svg-source' 'SVG source editor' 'ace/mode/text']
::
++  result-controls
  ^-  marl
  :~  ;div.file-actions(aria-label "SVG file controls")
        ;button#render.primary
          =type         "button"
          =title        "Render"
          =data-chord   "render"
          ;span: Render
        ==
        ;div.zoom-controls(aria-label "Zoom controls")
          ;button#zoom-in.icon-button
            =type        "button"
            =disabled    ""
            =title       "Zoom in"
            =aria-label  "Zoom in"
            ;span.zoom-icon.zoom-in-icon(aria-hidden "true");
          ==
          ;button#zoom-out.icon-button
            =type        "button"
            =disabled    ""
            =title       "Zoom out"
            =aria-label  "Zoom out"
            ;span.zoom-icon.zoom-out-icon(aria-hidden "true");
          ==
        ==
        ;button#fit
          =type         "button"
          =disabled     ""
          =title        "Fit graph"
          =data-chord   "fit-view"
          ;span: Fit
        ==
        ;button#reset-view
          =type         "button"
          =disabled     ""
          =title        "Reset view"
          =data-chord   "reset-view"
          ;span: Reset
        ==
      ==
  ==
::
++  result-body
  ^-  marl
  :~  ;pre#error.error(hidden "", role "alert");
      ;div#inspector.inspector(hidden "", aria-live "polite")
        ;div.selection-summary
          ;span#selection-kind.selection-kind;
          ;code#selection-id;
          ;button#delete-selection.danger-button(type "button")
            Delete
          ==
          ;button#clear-selection
            =type        "button"
            =aria-label  "Clear graph selection"
            ;span: Clear
          ==
        ==
        ;form#attribute-form.attribute-form
          ;label.control
            ;span: Label
            ;input#attr-label(type "text", maxlength "200");
          ==
          ;label.control
            ;span: Color
            ;input#attr-color(type "text", placeholder "#2563eb");
          ==
          ;label.control
            ;span: Line style
            ;select#attr-style
              ;option(value ""): Default
              ;option(value "solid"): Solid
              ;option(value "dashed"): Dashed
              ;option(value "dotted"): Dotted
              ;option(value "bold"): Bold
              ;option(value "invis"): Invisible
            ==
          ==
          ;*  node-attributes
          ;*  edge-attributes
          ;div.attribute-actions
            ;label.preference
              ;input#attr-change-all(type "checkbox");
              ;span: Change all
            ==
            ;label.preference
              ;input#attr-use-default(type "checkbox");
              ;span: Use as default
            ==
            ;button#apply-attributes(type "submit"): Apply
          ==
        ==
      ==
      ;div#preview-shell.preview-shell(data-state "empty")
        ;div.preview-actions(aria-label "Preview controls")
          ;+  fullscreen-svg
          ;button#fullscreen-zoom-out.preview-action.fullscreen-only
            =type        "button"
            =disabled    ""
            =title       "Zoom out"
            =aria-label  "Zoom out"
            ;span.zoom-icon.zoom-out-icon(aria-hidden "true");
          ==
          ;button#fullscreen-zoom-in.preview-action.fullscreen-only
            =type        "button"
            =disabled    ""
            =title       "Zoom in"
            =aria-label  "Zoom in"
            ;span.zoom-icon.zoom-in-icon(aria-hidden "true");
          ==
        ==
        ;div#empty-state.state-panel
          ;p.state-title: Nothing rendered yet
          ;p: Select Render to preview the current DOT source.
        ==
        ;div#loading-state.state-panel
          ;span.spinner(aria-hidden "true");
          ;p.state-title: Rendering graph
        ==
        ;div#disconnected-state.state-panel
          ;p.state-title: Renderer unavailable
          ;p: Check the ship connection, then try again.
        ==
        ;div#preview.preview(aria-live "polite", tabindex "0");
      ==
  ==
::
++  fullscreen-svg
  ::  urui's fullscreen toggle, expanding the preview shell.  It waits
  ::  hidden and disabled until there is a rendered SVG to expand.
  ^-  manx
  =/  toggle=manx
    (fullscreen-toggle:shell 'fullscreen-svg' 'preview-shell' 'SVG')
  toggle(a.g (weld a.g.toggle `mart`~[[%hidden ""] [%disabled ""]]))
::
++  node-attributes
  ::  Revealed by selecting a node, never by a band toggle.
  ^-  marl
  :~  ;div#node-controls.node-controls(hidden "")
        ;label#shape-control.control
          ;span: Shape
          ;select#attr-shape
            ;option(value ""): Default
            ;option(value "box"): Box
            ;option(value "ellipse"): Ellipse
            ;option(value "circle"): Circle
            ;option(value "diamond"): Diamond
            ;option(value "point"): Point
          ==
        ==
        ;label#fill-control.control
          ;span: Fill color
          ;input#attr-fillcolor(type "text", placeholder "#dbeafe");
        ==
      ==
  ==
::
++  edge-attributes
  ::  Revealed by selecting an edge, never by a band toggle.
  ^-  marl
  :~  ;div#edge-controls.edge-controls(hidden "")
        ;label.control
          ;span: Pen width
          ;input#attr-penwidth(type "number", min "0", step "any");
        ==
        ;label.control
          ;span: Arrowhead
          ;select#attr-arrowhead
            ;option(value ""): Default
            ;option(value "normal"): Normal
            ;option(value "empty"): Empty
            ;option(value "vee"): Vee
            ;option(value "dot"): Dot
            ;option(value "diamond"): Diamond
            ;option(value "none"): None
          ==
        ==
        ;label.control
          ;span: Arrowtail
          ;select#attr-arrowtail
            ;option(value ""): Default
            ;option(value "normal"): Normal
            ;option(value "empty"): Empty
            ;option(value "vee"): Vee
            ;option(value "dot"): Dot
            ;option(value "diamond"): Diamond
            ;option(value "none"): None
          ==
        ==
        ;label.control
          ;span: Arrow size
          ;input#attr-arrowsize(type "number", min "0", step "any");
        ==
        ;label.control
          ;span: Direction
          ;select#attr-dir
            ;option(value ""): Default
            ;option(value "forward"): Forward
            ;option(value "back"): Back
            ;option(value "both"): Both
            ;option(value "none"): None
          ==
        ==
        ;label.control
          ;span: Minimum length
          ;input#attr-minlen(type "number", min "0", step "1");
        ==
        ;label.control
          ;span: Weight
          ;input#attr-weight(type "number", min "0", step "1");
        ==
        ;label.control
          ;span: Font name
          ;input#attr-fontname(type "text", maxlength "80");
        ==
        ;label.control
          ;span: Font size
          ;input#attr-fontsize(type "number", min "0", step "any");
        ==
        ;label.control
          ;span: Font color
          ;input#attr-fontcolor(type "text", placeholder "#18181b");
        ==
      ==
  ==
::
++  help
  ^-  marl
  :~  ;div#fallback-help-content
        ;nav.help-links(aria-label "Graph Viz documentation")
          ;a
            =href    "/docs/d/graph-viz/dot-language"
            =target  "_blank"
            =rel     "noopener noreferrer"
            DOT Language Reference
          ==
        ==
        ;p: Write DOT on the left and inspect the SVG on the right.
        ;p: Drag the divider to resize the panes on larger screens.
        ;h3: Keyboard shortcuts
        ::  the app chords come from the table the dispatcher reads;
        ::  below them, what the editor and the preview add
        ;+  (shortcut-list:shell shortcuts)
        ;ul.shortcut-list
          ;li: Tab / Shift + Tab: indent / unindent
          ;li: Shift-click: select two nodes for an edge
          ;li: Delete: remove the selected node or edge
        ==
      ==
      ;div#docs-help-content.docs-help-content(hidden "")
        ;nav#docs-help-nav.docs-help-nav
          =aria-label  "Graph Viz documentation"
          =aria-busy  "true"
          ;p.docs-help-loading: Loading documentation…
        ==
      ==
      ;nav.help-links.help-skill-links
        =aria-label  "Graph Viz LLM skill files"
        ;a
          =href
            "https://github.com/jackfoxy/foxy-skills/tree/master/".
            "gviz-dot-syntax"
          =target  "_blank"
          =rel     "noopener noreferrer"
          DOT Syntax LLM Skill
        ==
        ;a
          =href
            "https://github.com/jackfoxy/foxy-skills/tree/master/".
            "gviz-gall-api"
          =target  "_blank"
          =rel     "noopener noreferrer"
          Gall API LLM Skill
        ==
        ;a
          =href
            "https://github.com/jackfoxy/foxy-skills/tree/master/".
            "gviz-patterns"
          =target  "_blank"
          =rel     "noopener noreferrer"
          Common Patterns LLM Skill
        ==
      ==
  ==
::
++  ace-config-js
  ^-  @t
  (config-js:uace ace-spec)
::
++  css
  ^-  @t
  %+  rap  3
  :~  %-  compose:ucss
      :~  %tokens  %controls  %shell  %explorer
          %tabs  %dialogs  %responsive
      ==
      app-css
  ==
::
++  app-css
  ::  Graph preview, zoom, inspector and fullscreen rules.
  ::
  ::  `#dot` is here rather than in urui's %shell section: that block
  ::  named a consumer id inside urui, and W9.5 moved it out.  The
  ::  inspector tokens stay consumer-owned.  Auto-render starts in this
  ::  markup and moves into the shared Settings card at boot.
  ::
  ^-  @t
  '''
  /* Keep these pages indexed by %docs; link to them from About. */
  #docs-help-nav [data-doc-path="release-notes"],
  #docs-help-nav [data-doc-path="roadmap"] {
    display: none;
  }

  :root {
    --inspector-background: #fffbeb;
    --inspector-border: #fde68a;
    --inspector-ink: #78350f;
  }

  :root[data-effective-theme='dark'] {
    --inspector-background: #33270e;
    --inspector-border: #854d0e;
    --inspector-ink: #fde68a;
  }

  .toolbar { align-items: center; }

  #explorer-pane-ship {
    align-items: center;
    border-bottom: 1px solid var(--border);
    display: flex;
    font-family: ui-monospace, monospace;
    font-size: 0.78rem;
    height: var(--editor-header-height, 3rem);
  }

  #editor-pane-head .pane-actions button,
  #preview-pane-head .pane-actions button {
    height: 2.25rem;
  }

  #svg-display button {
    align-items: center;
    display: inline-flex;
    justify-content: center;
  }

  #svg-display button p { margin: 0; }

  .save-icon {
    border: 1.5px solid currentcolor;
    border-radius: 2px;
    height: 0.9rem;
    position: relative;
    width: 0.9rem;
  }

  .save-icon::before, .save-icon::after {
    border: 1.5px solid currentcolor;
    content: '';
    left: 0.16rem;
    position: absolute;
    width: 0.42rem;
  }

  .save-icon::before {
    border-top: 0;
    height: 0.23rem;
    top: -0.02rem;
  }

  .save-icon::after {
    bottom: 0.07rem;
    height: 0.24rem;
  }

  #settings-modal .settings-card > .settings-field {
    margin-top: 1rem;
  }

  .settings-card .source-auto-render {
    align-items: center;
    display: inline-flex;
    gap: 0.4rem;
    justify-self: start;
    white-space: nowrap;
  }

  .zoom-controls { display: inline-flex; gap: 0.25rem; }

  .zoom-icon {
    border: 2px solid currentcolor;
    border-radius: 50%;
    display: block;
    height: 0.9rem;
    position: relative;
    width: 0.9rem;
  }

  .zoom-icon::after {
    background: currentcolor;
    content: '';
    height: 2px;
    left: 0.65rem;
    position: absolute;
    top: 0.72rem;
    transform: rotate(45deg);
    transform-origin: left center;
    width: 0.55rem;
  }

  .zoom-icon::before {
    background:
      linear-gradient(currentcolor, currentcolor) center / 0.35rem 2px
        no-repeat;
    content: '';
    inset: 0.1rem;
    position: absolute;
  }

  .zoom-in-icon::before {
    background:
      linear-gradient(currentcolor, currentcolor) center / 0.35rem 2px
        no-repeat,
      linear-gradient(currentcolor, currentcolor) center / 2px 0.35rem
        no-repeat;
  }

  /*  urui's controls band is a wrapping flex row that pads itself.
      Sized to its content, an auto-fit grid has room for one track
      and stacks every control, so the tools take the band's width. */
  #editor-pane-tools { border-bottom: 1px solid var(--border); }

  .visual-tools {
    align-items: end;
    display: grid;
    flex: 1 1 100%;
    gap: 0.5rem;
    grid-template-columns: repeat(auto-fit, minmax(7rem, 1fr));
  }

  .preview-shell {
    background-color: var(--preview-background);
    background-image: radial-gradient(
      var(--preview-grid) 0.8px, transparent 0.8px
    );
    background-size: 18px 18px;
    flex: 1;
    min-height: 0;
    overflow: hidden;
    position: relative;
  }

  .preview-actions {
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
    position: absolute;
    right: 0.75rem;
    top: 0.75rem;
    z-index: 3;
  }

  .preview-actions > button {
    align-items: center;
    background: var(--floating-control);
    display: inline-flex;
    height: 2rem;
    justify-content: center;
    padding: 0;
    width: 2rem;
  }

  .preview-actions > button[hidden] { display: none; }

  .preview {
    cursor: grab;
    inset: 0;
    overflow: hidden;
    position: absolute;
    touch-action: none;
  }

  .preview[hidden] { display: none; }

  .preview.is-panning { cursor: grabbing; }

  .preview svg, .ref-explorer-panel > svg {
    display: block;
    filter: none;
  }

  .preview svg {
    max-width: none;
    position: absolute;
    transform-origin: 0 0;
    user-select: none;
  }

  :root[data-effective-theme='dark'] .preview svg,
  :root[data-effective-theme='dark'] .ref-explorer-panel > svg {
    filter: invert(1) hue-rotate(180deg);
  }

  .preview .node, .preview .edge {
    cursor: pointer;
    transition: filter 120ms ease;
  }

  .preview .node:hover, .preview .edge:hover,
  .preview .node:focus-visible, .preview .edge:focus-visible {
    filter: drop-shadow(0 0 3px var(--selection-hover));
  }

  .preview .node.is-selected, .preview .edge.is-selected {
    filter: drop-shadow(0 0 2px var(--selection-active))
      drop-shadow(0 0 5px var(--selection-active));
  }

  #dot {
    background: var(--surface);
    border: 0;
    font: 0.9rem/1.55 ui-monospace, monospace;
    height: 100%;
    min-height: 12rem;
    outline: none;
    width: 100%;
  }

  #dot.ace_focus, #dot:focus-within {
    box-shadow: inset 0 0 0 2px var(--accent);
    outline: 3px solid var(--focus);
    outline-offset: -3px;
  }

  #svg-source.ace_focus, #svg-source:focus-within {
    box-shadow: inset 0 0 0 2px var(--accent);
    outline: 3px solid var(--focus);
    outline-offset: -3px;
  }

  /* urui's preview host for the svg store holds the preview shell, which
     fills it edge to edge. */
  #svg-preview {
    display: flex;
    flex-direction: column;
    overflow: hidden;
    padding: 0;
  }

  #svg-preview[hidden] { display: none; }

  [data-state='empty'] .preview,
  [data-state='loading'] .preview,
  [data-state='disconnected'] .preview { visibility: hidden; }

  /*  The panel stacks the SVG source host, the preview host, then
      this body.  The body holds only the error and the inspector, so
      it goes first and takes its content's height: shown, they sit at
      the top and push the preview down; hidden, it is empty. */
  #preview-body {
    flex: 0 0 auto;
    order: -1;
  }

  .inspector {
    background: var(--inspector-background);
    border-bottom: 1px solid var(--inspector-border);
    color: var(--inspector-ink);
    display: grid;
    gap: 0.6rem;
    min-height: 2.5rem;
    padding: 0.35rem 0.75rem;
  }

  .inspector[hidden] { display: none; }

  .inspector code { overflow-wrap: anywhere; }

  .selection-kind { font-size: 0.75rem; font-weight: 700; }

  .selection-summary {
    align-items: center;
    display: flex;
    gap: 0.5rem;
  }

  .selection-summary code { flex: 1; }

  .attribute-form {
    align-items: end;
    display: grid;
    gap: 0.5rem;
    grid-template-columns: repeat(5, minmax(5rem, 1fr)) auto;
  }

  /* `display` beats the `hidden` attribute, so every grid here needs
     its own [hidden] rule or `.hidden = true` is a no-op. */
  .attribute-form[hidden] { display: none; }

  .node-controls, .edge-controls {
    display: grid;
    gap: 0.5rem;
    grid-column: 1 / -1;
    grid-template-columns: repeat(auto-fit, minmax(6rem, 1fr));
  }

  .node-controls[hidden], .edge-controls[hidden] { display: none; }

  .attribute-actions {
    align-items: center;
    display: flex;
    gap: 0.75rem;
  }

  .preview-pane { flex-direction: column; }

  .workspace[data-layout='rows'] .preview-pane {
    border-top: 1px solid var(--border);
  }

  @media (max-width: 760px) {
    .visual-tools, .attribute-form {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }

  }
  '''
::
++  javascript
  |=  our=@p
  ^-  @t
  %+  rap  3
  :~  (emit:ucfg (spec our))
      core:ujs
      app-js
  ==
::
++  app-js
  ^-  @t
  '''
  const templates = {
    flowchart: [
      'digraph flow {',
      '  rankdir=LR',
      '  node [shape=box]',
      '  Start -> Plan -> Build -> Done',
      '}'
    ].join('\n'),
    'strict-digraph': [
      'strict digraph unique_edges {',
      '  rankdir=LR',
      '  node [shape=box]',
      '  Start -> Validate [label=first]',
      '  Start -> Validate [label="last wins", color=blue]',
      '  Validate -> Done',
      '}'
    ].join('\n'),
    'state-machine': [
      'digraph states {',
      '  rankdir=LR',
      '  node [shape=circle]',
      '  start [shape=doublecircle]',
      '  start -> idle',
      '  idle -> running [label=start]',
      '  running -> idle [label=stop]',
      '  running -> done [label=finish]',
      '  done [shape=doublecircle]',
      '}'
    ].join('\n'),
    dependencies: [
      'digraph dependencies {',
      '  rankdir=LR',
      '  node [shape=box]',
      '  app -> {ui core}',
      '  ui -> core',
      '  core -> {util log}',
      '  log -> util',
      '}'
    ].join('\n'),
    clusters: [
      'digraph architecture {',
      '  node [shape=box]',
      '  subgraph cluster_web {',
      '    label="Web"',
      '    browser -> gateway',
      '  }',
      '  subgraph cluster_data {',
      '    label="Data"',
      '    api -> database',
      '  }',
      '  gateway -> api',
      '}'
    ].join('\n')
  };
  const template = document.querySelector('#template');
  const button = document.querySelector('#render');
  const error = document.querySelector('#error');
  const inspector = document.querySelector('#inspector');
  const selectionKind = document.querySelector('#selection-kind');
  const selectionId = document.querySelector('#selection-id');
  const clearSelection = document.querySelector('#clear-selection');
  const deleteSelection = document.querySelector('#delete-selection');
  const attributeForm = document.querySelector('#attribute-form');
  const nodeControls = document.querySelector('#node-controls');
  const edgeControls = document.querySelector('#edge-controls');
  const attrLabel = document.querySelector('#attr-label');
  const attrShape = document.querySelector('#attr-shape');
  const attrColor = document.querySelector('#attr-color');
  const attrFillcolor = document.querySelector('#attr-fillcolor');
  const attrStyle = document.querySelector('#attr-style');
  const attrPenwidth = document.querySelector('#attr-penwidth');
  const attrArrowhead = document.querySelector('#attr-arrowhead');
  const attrArrowtail = document.querySelector('#attr-arrowtail');
  const attrArrowsize = document.querySelector('#attr-arrowsize');
  const attrDir = document.querySelector('#attr-dir');
  const attrMinlen = document.querySelector('#attr-minlen');
  const attrWeight = document.querySelector('#attr-weight');
  const attrFontname = document.querySelector('#attr-fontname');
  const attrFontsize = document.querySelector('#attr-fontsize');
  const attrFontcolor = document.querySelector('#attr-fontcolor');
  const attrChangeAll = document.querySelector('#attr-change-all');
  const attrUseDefault = document.querySelector('#attr-use-default');
  const newNodeName = document.querySelector('#new-node-name');
  const newNodeCategory = document.querySelector('#new-node-category');
  const newNodeShape = document.querySelector('#new-node-shape');
  const addNode = document.querySelector('#add-node');
  const drawEdge = document.querySelector('#draw-edge');
  const preview = document.querySelector('#preview');
  const fullscreenSvg = document.querySelector('#fullscreen-svg');
  const previewShell = document.querySelector('#preview-shell');
  const renderStatus = document.querySelector('#render-status');
  const sourceStatus = document.querySelector('#source-status');
  const zoomOut = document.querySelector('#zoom-out');
  const zoomIn = document.querySelector('#zoom-in');
  const fullscreenZoomOut = document.querySelector('#fullscreen-zoom-out');
  const fullscreenZoomIn = document.querySelector('#fullscreen-zoom-in');
  const resetView = document.querySelector('#reset-view');
  const fit = document.querySelector('#fit');
  const autoRender = document.querySelector('#auto-render');
  const theme = document.querySelector('#theme');
  const help = document.querySelector('#help');
  const settings = document.querySelector('#settings');
  const workbench = document.querySelector('#workbench');
  const explorerPane = document.querySelector('#explorer-pane');
  const workspace = document.querySelector('#workspace');
  const splitter = document.querySelector('#splitter');
  const config = window.urui.config;
  //  urui owns the DOT and SVG documents, their editors, files, tree,
  //  references, and source/preview; graph-viz supplies rendering and the
  //  fields that link a rendered SVG to the DOT tab it came from.
  const runtime = window.urui.runtime({
    //  the browser specs pin Ace's keyboard platform
    acePlatform: window.__GVIZ_BROWSER_TEST__?.acePlatform,
    elements: {
      explorerPane,
      editorPane: document.querySelector('#editor-pane'),
      resultPane: document.querySelector('#preview-pane')
    },
    onChange: () => queueSaveSession(),
    onResize: () => closeFileContext(),
    refs: {
      'svg-source': {
        create: ({label, text}) => {
          const source = validSavedSource(text);
          if (!source) return undefined;
          return {label: String(label), data: {text: source}};
        },
        render: (panel, ref) => {
          const source = document.createElement('pre');
          source.className = 'ref-source';
          source.textContent = String(ref.data?.text ?? '');
          panel.append(source);
        },
        validate: (data) => {
          const source = validSavedSource(data?.text);
          return source === undefined ? undefined : {text: source};
        }
      }
    },
    session: {
      read: (key) => {
        if (key === 'view') return view;
        if (key === 'preferences.autoRender') return autoRender.checked;
        return undefined;
      },
      validate: (key, value) => {
        if (key === 'view') return validView(value);
        if (key === 'preferences.autoRender') return value !== false;
        return undefined;
      }
    },
    shortcuts: {
      preview: () => Boolean(currentSvg),
      onKeydown: (event) => {
        const focus = event.target || document.activeElement;
        if (focus !== preview && !preview.contains(focus)) return false;
        if (event.key === 'Escape' && selectedItems.length) {
          clearVisualSelection();
          preview.focus();
          return true;
        }
        if ((event.key === 'Delete' || event.key === 'Backspace')
          && selectedItems.length === 1) {
          deleteSelectedItem();
          return true;
        }
        return false;
      }
    },
    documents: {
      dot: {
        activate: () => {
          invalidateRender();
          clearTimeout(renderTimer);
          clearVisualSelection();
          error.hidden = true;
          setEditorProblem();
          sourceStatus.textContent = 'Ready';
        },
        afterActivate: (tab, choices) => {
          if (choices.restore || choices.renderSelected === false) return;
          if (autoRender.checked) renderNow();
        }
      },
      svg: {
        fields: {
          defaults: (init) => ({
            editBaseSource: init.text ?? '',
            view: undefined,
            sourceDotId: undefined
          }),
          validate: (candidate, tab, ids) => ({
            editBaseSource: validSavedSource(candidate.editBaseSource)
              ?? tab.text,
            view: validView(candidate.view),
            sourceDotId: ids.get('dot')?.has(candidate.sourceDotId)
              ? candidate.sourceDotId
              : undefined
          })
        },
        //  the tab being left keeps its pan and zoom
        activate: (tab, choices) => {
          const left = choices.previousId
            ? docs.get('svg', choices.previousId) : undefined;
          if (left && currentSvg) left.view = {...view};
          pendingView = validView(tab.view) ?? pendingView;
        },
        loaded: (tab) => {
          tab.editBaseSource = tab.text;
          syncSvgSourceRef(tab);
        },
        saved: (tab) => {
          tab.editBaseSource = tab.text;
          syncSvgSourceRef(tab);
        }
      }
    }
  });
  const docs = runtime.documents;
  const renderDelay = 350;
  const minScale = 0.05;
  const maxScale = 32;
  const isMac = /Mac|iPhone|iPad|iPod/.test(
    navigator.platform || navigator.userAgent || ''
  );
  const nodeShapeCategories = {
    'basic-shapes': [
      'ellipse', 'circle', 'egg', 'triangle', 'box', 'square',
      'plaintext', 'plain', 'diamond', 'trapezium', 'parallelogram',
      'house', 'pentagon', 'hexagon', 'septagon', 'octagon'
    ],
    'basic-symbols': [
      'note', 'tab', 'folder', 'box3d', 'component', 'underline',
      'cylinder'
    ],
    'special-shapes': [
      'doublecircle', 'invtriangle', 'invtrapezium', 'invhouse',
      'doubleoctagon', 'tripleoctagon', 'Mdiamond', 'Msquare',
      'Mcircle', 'star'
    ],
    'gene-expression-symbols': [
      'promoter', 'cds', 'terminator', 'utr', 'insulator', 'ribosite',
      'rnastab', 'proteasesite', 'proteinstab'
    ],
    'dna-construction-symbols': [
      'primersite', 'restrictionsite', 'fivepoverhang',
      'threepoverhang', 'noverhang', 'assembly', 'signature',
      'rpromoter', 'larrow', 'rarrow', 'lpromoter'
    ],
    'other-shapes': [
      'polygon', 'oval', 'point', 'none', 'rect', 'rectangle'
    ]
  };
  const nodeShapes = [
    '',
    ...new Set(Object.values(nodeShapeCategories).flat())
  ];
  const arrowShapes = [
    '', 'normal', 'empty', 'vee', 'dot', 'diamond', 'none'
  ];
  const edgeDirections = ['', 'forward', 'back', 'both', 'none'];
  let requestUid = 0;
  let latestRequestUid = 0;
  let renderTimer;
  let currentSvg;
  let graphSize = {width: 1, height: 1};
  let view = {scale: 1, x: 0, y: 0};
  let panPoint;
  let lastSvgSource = '';
  let pendingView;
  let selectedItems = [];
  let draggedSvgSource;
  let inheritNewNodeShape = false;

  //  urui mounts both editors in `docs.start()`; they are bound here once
  //  it has, and the hooks above guard for the start that precedes it
  let editor;
  let svgEditor;

  const refreshEditor = runtime.refreshEditors;

  const activeDotTab = () => docs.active('dot');
  const activeSvgTab = () => docs.active('svg');

  function svgSourceRefLabel(tab) {
    return `${tab.label}-source`;
  }

  function syncSvgSourceRef(tab, text = tab?.text) {
    if (!tab || !explorer.refs.forParent('svg-source', tab.id)) return;
    explorer.refs.update('svg-source', tab.id, {
      label: svgSourceRefLabel(tab),
      data: {text: String(text ?? '')}
    });
  }

  function openSvgSourceRef(tab, text) {
    return explorer.refs.open({
      kind: 'svg-source',
      parentId: tab.id,
      label: svgSourceRefLabel(tab),
      text
    });
  }

  //  An SVG tab shows its source in urui's editor or its drawing in the
  //  preview; everything graph-viz draws belongs to the preview.
  function svgShowingSource() {
    return activeSvgTab()?.display === 'source';
  }

  function svgTabEdited(tab) {
    return tab.text !== tab.editBaseSource;
  }

  function clearSvgDocument() {
    clearVisualSelection();
    preview.replaceChildren();
    currentSvg = undefined;
    lastSvgSource = '';
    setPreviewControls(false);
    setState('empty', 'Empty');
  }

  //  The svg previewer's `show`: draw the tab's text, or say why not.
  function showSvg(tab) {
    if (!tab?.text) {
      clearSvgDocument();
      return;
    }
    try {
      validateSource(tab.text);
      installSvg(tab.text);
      error.hidden = true;
    } catch (cause) {
      currentSvg = undefined;
      preview.replaceChildren();
      error.textContent = `Invalid SVG: ${cause.message || cause}`;
      error.hidden = false;
      setPreviewControls(true);
      setState('ready', 'Invalid SVG');
      return;
    }
    setPreviewControls(true);
    setState('ready', tab.path ? 'Loaded' : 'Rendered');
  }

  //  One svg store, so one instance: it moves the preview shell, with
  //  its pan and zoom, into the store's host.  The inspector stays in
  //  the panel body, which the css puts above the host.
  function svgPreviewer({host}) {
    host.append(previewShell);
    return {
      show: showSvg,
      hide: () => {
        clearVisualSelection();
        setViewControls(false);
      },
      dispose: () => previewShell.remove()
    };
  }

  //  a reference draws the same safe SVG, without the pan and zoom
  svgPreviewer.render = (panel, text) => {
    try {
      panel.append(document.importNode(parseSvg(text), true));
    } catch (_) {
      const source = document.createElement('pre');
      source.className = 'ref-source';
      source.textContent = text;
      panel.append(source);
    }
  };

  docs.previews.register('svg', svgPreviewer);

  const applyTheme = runtime.theme.apply;

  function setState(state, label) {
    previewShell.dataset.state = state;
    renderStatus.textContent = label;
  }

  function populateNewNodeShapes() {
    const shapes = nodeShapeCategories[newNodeCategory.value]
      || nodeShapeCategories['basic-shapes'];
    const options = shapes.map((shape) => {
      const option = document.createElement('option');
      option.value = shape;
      option.textContent = shape || 'Default';
      return option;
    });
    newNodeShape.replaceChildren(...options);
    newNodeShape.value = shapes[0];
    inheritNewNodeShape = false;
  }

  function showNewNodeDefaultShape(shape) {
    const category = Object.entries(nodeShapeCategories).find((entry) => {
      return entry[1].includes(shape);
    });
    if (category) {
      newNodeCategory.value = category[0];
      populateNewNodeShapes();
      newNodeShape.value = shape;
    }
    inheritNewNodeShape = true;
  }

  function populateAttributeShapes() {
    const options = nodeShapes.map((shape) => {
      const option = document.createElement('option');
      option.value = shape;
      option.textContent = shape || 'Default';
      return option;
    });
    attrShape.replaceChildren(...options);
  }

  function setViewControls(enabled) {
    const active = enabled && !svgShowingSource();
    zoomOut.disabled = !active;
    zoomIn.disabled = !active;
    fullscreenZoomOut.disabled = !active;
    fullscreenZoomIn.disabled = !active;
    resetView.disabled = !active;
    fit.disabled = !active;
    fullscreenSvg.hidden = !active;
  }

  function setPreviewControls(enabled) {
    setViewControls(enabled);
    fullscreenSvg.disabled = !enabled;
  }

  //  urui's toggle expands and returns the preview shell; the graph
  //  refits to whichever size it lands in
  function refitAfterFullscreen() {
    if (currentSvg && !svgShowingSource()) {
      requestAnimationFrame(fitToWindow);
    }
  }

  const setHelpOpen = runtime.dialogs.setHelpOpen;
  const explorer = runtime.explorer;
  const setExplorerView = explorer.setView;
  const docsTabs = explorer.docs.list();
  const refTabs = explorer.refs.list();
  const openDocsTab = explorer.docs.open;
  const closeFileContext = explorer.context.close;

  const validateSource = runtime.session.validateSource;
  const validSavedSource = (source) => {
    try {
      return validateSource(source);
    } catch (_) {
      return undefined;
    }
  };
  const saveSession = runtime.session.save;
  const queueSaveSession = runtime.session.queue;

  function validView(candidate) {
    if (!candidate || typeof candidate !== 'object') return undefined;
    const values = [candidate.scale, candidate.x, candidate.y];
    if (!values.every(Number.isFinite)) return undefined;
    if (Math.abs(candidate.x) > 1e7 || Math.abs(candidate.y) > 1e7) {
      return undefined;
    }
    return {
      scale: clamp(candidate.scale, minScale, maxScale),
      x: candidate.x,
      y: candidate.y
    };
  }

  function showClientProblem(message) {
    setEditorProblem();
    error.textContent = message;
    error.hidden = false;
    setState(currentSvg ? 'ready' : 'empty', 'Input error');
  }

  function invalidateRender() {
    latestRequestUid = ++requestUid;
  }

  function formatProblem(problem) {
    if (problem.kind === 'parse') {
      return `Line ${problem.line}, column ${problem.column}: `
        + (problem.message || 'syntax error');
    }
    if (problem.kind === 'unsupported-feature') {
      return `Unsupported feature: ${problem.message}`;
    }
    if (problem.kind === 'layout') {
      return `Layout error: ${problem.message}`;
    }
    return problem.message || problem.kind || 'render failed';
  }

  function showProblem(problem) {
    setEditorProblem(problem.kind === 'parse' ? problem : undefined);
    error.textContent = formatProblem(problem);
    error.hidden = false;
    const hasPreview = Boolean(preview.querySelector('svg'));
    setState(hasPreview ? 'ready' : 'empty', 'Render failed');
  }

  function setEditorProblem(problem) {
    editor?.setDiagnostic(problem);
  }

  function dotTokens(source) {
    const tokens = [];
    const symbols = '{}[];,:=+';
    let index = 0;
    let lineStart = true;
    while (index < source.length) {
      const char = source[index];
      if (/\s/.test(char)) {
        if (char === '\n') lineStart = true;
        index += 1;
        continue;
      }
      if (source.startsWith('//', index)
        || (char === '#' && lineStart)) {
        const newline = source.indexOf('\n', index);
        index = newline < 0 ? source.length : newline;
        continue;
      }
      if (source.startsWith('/*', index)) {
        const close = source.indexOf('*/', index + 2);
        index = close < 0 ? source.length : close + 2;
        continue;
      }
      lineStart = false;
      const start = index;
      if (char === '"') {
        let value = '';
        index += 1;
        while (index < source.length) {
          const current = source[index];
          if (current === '"') {
            index += 1;
            break;
          }
          if (current === '\\' && index + 1 < source.length) {
            const next = source[index + 1];
            if (next === '"') {
              value += '"';
              index += 2;
              continue;
            }
            if (next === '\n') {
              index += 2;
              continue;
            }
            if (next === '\r' && source[index + 2] === '\n') {
              index += 3;
              continue;
            }
            value += '\\' + next;
            index += 2;
            continue;
          }
          value += current;
          index += 1;
        }
        tokens.push({type: 'id', value, start, end: index, quoted: true});
        continue;
      }
      if (source.startsWith('->', index)
        || source.startsWith('--', index)) {
        tokens.push({
          type: 'edge',
          value: source.slice(index, index + 2),
          start,
          end: index + 2
        });
        index += 2;
        continue;
      }
      if (symbols.includes(char)) {
        tokens.push({type: 'symbol', value: char, start, end: index + 1});
        index += 1;
        continue;
      }
      while (index < source.length) {
        const next = source[index];
        if (/\s/.test(next) || symbols.includes(next)) break;
        if (source.startsWith('->', index)
          || source.startsWith('--', index)
          || source.startsWith('//', index)
          || source.startsWith('/*', index)) break;
        index += 1;
      }
      if (index === start) index += 1;
      tokens.push({
        type: 'id',
        value: source.slice(start, index),
        start,
        end: index,
        quoted: false
      });
    }
    return tokens;
  }

  function matchingToken(tokens, index, open, close) {
    let depth = 0;
    for (let cursor = index; cursor < tokens.length; cursor += 1) {
      if (tokens[cursor].value === open) depth += 1;
      if (tokens[cursor].value === close) depth -= 1;
      if (depth === 0) return cursor;
    }
    return tokens.length - 1;
  }

  function parseDotId(tokens, index) {
    const token = tokens[index];
    if (!token || token.type !== 'id') return undefined;
    let value = token.value;
    let cursor = index + 1;
    while (tokens[cursor]?.value === '+'
      && tokens[cursor + 1]?.type === 'id') {
      value += tokens[cursor + 1].value;
      cursor += 2;
    }
    return {value, next: cursor, quoted: token.quoted};
  }

  function consumeAttributes(tokens, index) {
    let cursor = index;
    while (tokens[cursor]?.value === '[') {
      cursor = matchingToken(tokens, cursor, '[', ']') + 1;
    }
    return cursor;
  }

  function namesFromStatements(statements) {
    const names = new Set();
    for (const statement of statements) {
      for (const name of statement.nodeNames || []) names.add(name);
    }
    return [...names];
  }

  function parseDotEndpoint(tokens, index, limit) {
    let cursor = index;
    const token = tokens[cursor];
    const isSubgraph = token?.type === 'id'
      && !token.quoted
      && token.value.toLowerCase() === 'subgraph';
    if (isSubgraph) {
      cursor += 1;
      if (tokens[cursor]?.value !== '{') {
        const name = parseDotId(tokens, cursor);
        if (name) cursor = name.next;
      }
    }
    if (tokens[cursor]?.value === '{') {
      const close = Math.min(
        matchingToken(tokens, cursor, '{', '}'),
        limit
      );
      const nested = parseDotStatementList(tokens, cursor + 1, close);
      return {
        values: namesFromStatements(nested),
        next: close + 1,
        nested,
        simple: false
      };
    }
    const id = parseDotId(tokens, cursor);
    if (!id) return undefined;
    cursor = id.next;
    let simple = true;
    for (let port = 0; port < 2 && tokens[cursor]?.value === ':'; port += 1) {
      const part = parseDotId(tokens, cursor + 1);
      if (!part) break;
      simple = false;
      cursor = part.next;
    }
    return {values: [id.value], next: cursor, nested: [], simple};
  }

  function finishDotStatement(tokens, index) {
    if (tokens[index]?.value === ';') return index + 1;
    return index;
  }

  function dotStatementRange(tokens, start, next) {
    const last = tokens[Math.max(start, next - 1)];
    return {start: tokens[start].start, end: last.end};
  }

  function parseDotStatement(tokens, start, limit) {
    const firstId = parseDotId(tokens, start);
    const lower = firstId?.value.toLowerCase();
    if (firstId && !firstId.quoted
      && ['graph', 'node', 'edge'].includes(lower)
      && tokens[firstId.next]?.value === '[') {
      const next = finishDotStatement(
        tokens,
        consumeAttributes(tokens, firstId.next)
      );
      return {next, statements: []};
    }
    if (firstId && tokens[firstId.next]?.value === '=') {
      const value = parseDotId(tokens, firstId.next + 1);
      const next = finishDotStatement(
        tokens,
        value ? value.next : firstId.next + 1
      );
      return {next, statements: []};
    }
    const first = parseDotEndpoint(tokens, start, limit);
    if (!first) return {next: start + 1, statements: []};
    let cursor = first.next;
    const nested = [...first.nested];
    if (tokens[cursor]?.type !== 'edge') {
      if (first.nested.length) {
        return {
          next: finishDotStatement(tokens, cursor),
          statements: nested
        };
      }
      cursor = consumeAttributes(tokens, cursor);
      cursor = finishDotStatement(tokens, cursor);
      return {
        next: cursor,
        statements: [{
          kind: 'node',
          nodeNames: first.values,
          edges: [],
          ...dotStatementRange(tokens, start, cursor)
        }]
      };
    }
    const edges = [];
    const edgeParts = [];
    let simpleEdges = first.simple;
    const nodeNames = new Set(first.values);
    let left = first.values;
    while (tokens[cursor]?.type === 'edge') {
      const operator = tokens[cursor].value;
      const right = parseDotEndpoint(tokens, cursor + 1, limit);
      if (!right) break;
      simpleEdges = simpleEdges && right.simple;
      nested.push(...right.nested);
      for (const tail of left) {
        for (const head of right.values) {
          edges.push(tail + operator + head);
          edgeParts.push({tail, head, operator});
        }
      }
      for (const name of right.values) nodeNames.add(name);
      left = right.values;
      cursor = right.next;
    }
    cursor = consumeAttributes(tokens, cursor);
    cursor = finishDotStatement(tokens, cursor);
    return {
      next: cursor,
      statements: [...nested, {
        kind: 'edge',
        nodeNames: [...nodeNames],
        edges,
        edgeParts,
        simpleEdges,
        ...dotStatementRange(tokens, start, cursor)
      }]
    };
  }

  function parseDotStatementList(tokens, start, limit) {
    const statements = [];
    let cursor = start;
    while (cursor < limit) {
      if (tokens[cursor]?.value === ';'
        || tokens[cursor]?.value === ',') {
        cursor += 1;
        continue;
      }
      const parsed = parseDotStatement(tokens, cursor, limit);
      statements.push(...parsed.statements);
      cursor = parsed.next > cursor ? parsed.next : cursor + 1;
    }
    return statements;
  }

  function dotStatements(source) {
    const tokens = dotTokens(source);
    const open = tokens.findIndex((token) => token.value === '{');
    if (open < 0) return [];
    const close = matchingToken(tokens, open, '{', '}');
    return parseDotStatementList(tokens, open + 1, close);
  }

  function graphBody(source) {
    const tokens = dotTokens(source);
    const open = tokens.findIndex((token) => token.value === '{');
    if (open < 0) throw new Error('Graph body not found');
    const header = tokens.slice(0, open).find((token) => {
      const value = token.value.toLowerCase();
      return !token.quoted && (value === 'graph' || value === 'digraph');
    });
    if (!header) throw new Error('Graph type not found');
    const close = matchingToken(tokens, open, '{', '}');
    if (tokens[close]?.value !== '}') {
      throw new Error('Graph closing brace not found');
    }
    return {
      close: tokens[close].start,
      operator: header.value.toLowerCase() === 'digraph' ? '->' : '--'
    };
  }

  function dotIdSource(value) {
    const identity = value.trim();
    const keywords = [
      'strict', 'graph', 'digraph', 'node', 'edge', 'subgraph'
    ];
    const bareName = /^[A-Za-z_\u0080-\u00ff][A-Za-z0-9_\u0080-\u00ff]*$/;
    const numeral = /^-?(?:\.[0-9]+|[0-9]+(?:\.[0-9]*)?)$/;
    if (!identity || identity.length > 80) {
      throw new Error('Node names must contain 1 to 80 characters');
    }
    if (/[\0\r\n\\]/.test(identity)) {
      throw new Error('Node names cannot contain controls or backslashes');
    }
    if ((bareName.test(identity) || numeral.test(identity))
      && !keywords.includes(identity.toLowerCase())) return identity;
    return `"${identity.replace(/"/g, '\\"')}"`;
  }

  function dotValueSource(value, maximum = 200) {
    if (value.length > maximum || /[\0\r\n]/.test(value)) {
      throw new Error(`Attribute values must be at most ${maximum} characters`);
    }
    if (value.endsWith('\\')) {
      throw new Error('Attribute values cannot end with a backslash');
    }
    return `"${value.replace(/"/g, '\\"')}"`;
  }

  function validColor(value) {
    if (!value) return true;
    return /^#[0-9A-Fa-f]{6}$/.test(value)
      || /^[A-Za-z][A-Za-z0-9]*$/.test(value);
  }

  function insertRootStatement(source, statement) {
    const body = graphBody(source);
    const before = source.slice(0, body.close);
    const newline = before.endsWith('\n') ? '' : '\n';
    return before + newline + `  ${statement}\n` + source.slice(body.close);
  }

  function sourceDifference(before, after) {
    let start = 0;
    while (start < before.length && start < after.length
      && before[start] === after[start]) start += 1;
    let beforeEnd = before.length;
    let afterEnd = after.length;
    while (beforeEnd > start && afterEnd > start
      && before[beforeEnd - 1] === after[afterEnd - 1]) {
      beforeEnd -= 1;
      afterEnd -= 1;
    }
    return {
      start,
      end: beforeEnd,
      replacement: after.slice(start, afterEnd)
    };
  }

  function applyVisualMutation(before, after) {
    validateSource(after);
    if (before === after) return;
    const edit = sourceDifference(before, after);
    editor.replaceRange(edit.start, edit.end, edit.replacement);
    renderNow();
  }

  function mutationProblem(cause) {
    showClientProblem(cause instanceof Error ? cause.message : String(cause));
  }

  function addVisualNode() {
    try {
      const identity = newNodeName.value.trim();
      const id = dotIdSource(identity);
      const shape = inheritNewNodeShape ? '' : newNodeShape.value;
      if (!nodeShapes.includes(shape)) {
        throw new Error('Unsupported node shape');
      }
      const currentSource = editor.getSource();
      const exists = dotStatements(currentSource).some((statement) => {
        return statement.nodeNames.includes(identity);
      });
      if (exists) throw new Error('A node with that name already exists');
      const source = insertRootStatement(
        currentSource,
        shape ? `${id} [shape=${shape}]` : id
      );
      newNodeName.value = '';
      applyVisualMutation(currentSource, source);
    } catch (cause) {
      mutationProblem(cause);
    }
  }

  function drawSelectedEdge() {
    try {
      if (selectedItems.length !== 2
        || selectedItems.some((item) => item.kind !== 'node')) {
        throw new Error('Shift-click two nodes before drawing an edge');
      }
      const source = editor.getSource();
      const body = graphBody(source);
      const [tail, head] = selectedItems.map((item) => item.identity);
      const identity = tail + body.operator + head;
      const exists = dotStatements(source).some((statement) => {
        return statement.edges.includes(identity);
      });
      if (exists) throw new Error('That edge already exists');
      const edge = `${dotIdSource(tail)} ${body.operator} ${dotIdSource(head)}`;
      applyVisualMutation(source, insertRootStatement(source, edge));
    } catch (cause) {
      mutationProblem(cause);
    }
  }

  function statementRemovalRange(source, statement) {
    const lineStart = source.lastIndexOf('\n', statement.start - 1) + 1;
    const nextLine = source.indexOf('\n', statement.end);
    const lineEnd = nextLine < 0 ? source.length : nextLine + 1;
    const before = source.slice(lineStart, statement.start).trim();
    const afterEnd = nextLine < 0 ? source.length : nextLine;
    const after = source.slice(statement.end, afterEnd).trim();
    if (!before && !after) return {start: lineStart, end: lineEnd};
    return {start: statement.start, end: statement.end};
  }

  function removeStatementRanges(source, statements) {
    const ordered = statements.map((statement) => {
      return statementRemovalRange(source, statement);
    })
      .sort((left, right) => left.start - right.start);
    const merged = [];
    for (const range of ordered) {
      const previous = merged.at(-1);
      if (previous && range.start <= previous.end) {
        previous.end = Math.max(previous.end, range.end);
      } else {
        merged.push({...range});
      }
    }
    const ranges = merged.reverse();
    let result = source;
    for (const range of ranges) {
      result = result.slice(0, range.start) + result.slice(range.end);
    }
    return result;
  }

  function deleteSelectedItem() {
    try {
      if (selectedItems.length !== 1) {
        throw new Error('Select one node or edge to delete');
      }
      const selected = selectedItems[0];
      const source = editor.getSource();
      const statements = dotStatements(source);
      let removals;
      if (selected.kind === 'edge') {
        const statement = statements.find((candidate) => {
          return candidate.edges.includes(selected.identity);
        });
        if (!statement || statement.edges.length !== 1) {
          throw new Error('Edit edge chains or grouped edges in DOT');
        }
        removals = [statement];
      } else {
        removals = statements.filter((statement) => {
          return statement.nodeNames.includes(selected.identity);
        });
        const unsafe = removals.some((statement) => {
          return statement.kind === 'edge' && statement.edges.length !== 1;
        });
        if (unsafe) {
          throw new Error('Edit nodes used in chains or groups in DOT');
        }
      }
      if (!removals.length) throw new Error('Source statement not found');
      applyVisualMutation(source, removeStatementRanges(source, removals));
    } catch (cause) {
      mutationProblem(cause);
    }
  }

  function editableStatement(kind, identity, source = editor.getSource()) {
    const statements = dotStatements(source);
    if (kind === 'edge') {
      return statements.find((candidate) => {
        return candidate.edges.includes(identity);
      });
    }
    const matches = statements.filter((statement) => {
      return statement.kind === 'node'
        && statement.nodeNames.length === 1
        && statement.nodeNames[0] === identity;
    });
    return matches.at(-1);
  }

  function splitEdgeStatement(source, statement) {
    if (statement.edges.length < 2 || !statement.simpleEdges) {
      return source;
    }
    const parsed = readStatementAttributes(statement, source);
    const lineStart = source.lastIndexOf('\n', statement.start - 1) + 1;
    const indent = source.slice(lineStart, statement.start)
      .match(/^\s*/)?.[0] || '';
    const statements = statement.edgeParts.map((edge) => {
      const base = dotIdSource(edge.tail) + ' ' + edge.operator + ' '
        + dotIdSource(edge.head);
      return writeStatementAttributes({...parsed, base});
    });
    const replacement = statements.join('\n' + indent);
    return source.slice(0, statement.start) + replacement
      + source.slice(statement.end);
  }

  function readStatementAttributes(statement, source = editor.getSource()) {
    if (!statement) return {base: '', semicolon: false, attributes: new Map()};
    const segment = source.slice(statement.start, statement.end);
    const tokens = dotTokens(segment);
    const firstOpen = tokens.findIndex((token) => token.value === '[');
    const semicolon = tokens.at(-1)?.value === ';';
    if (firstOpen < 0) {
      const end = semicolon ? tokens.at(-1).start : segment.length;
      return {
        base: segment.slice(0, end).trimEnd(),
        semicolon,
        attributes: new Map()
      };
    }
    if (/\/\*|\/\//.test(segment.slice(tokens[firstOpen].start))) {
      throw new Error('Edit attributes containing comments in DOT');
    }
    const attributes = new Map();
    let cursor = firstOpen;
    let lastClose = firstOpen;
    while (tokens[cursor]?.value === '[') {
      const close = matchingToken(tokens, cursor, '[', ']');
      let item = cursor + 1;
      while (item < close) {
        if (tokens[item].value === ',' || tokens[item].value === ';') {
          item += 1;
          continue;
        }
        const key = parseDotId(tokens, item);
        if (!key || tokens[key.next]?.value !== '=') {
          throw new Error('Edit complex attribute lists in DOT');
        }
        const valueStart = key.next + 1;
        const value = parseDotId(tokens, valueStart);
        if (!value || value.next > close) {
          throw new Error('Edit complex attribute lists in DOT');
        }
        const rawStart = tokens[valueStart].start;
        const rawEnd = tokens[value.next - 1].end;
        attributes.set(key.value.toLowerCase(), {
          name: key.value,
          nameRaw: segment.slice(
            tokens[item].start,
            tokens[key.next - 1].end
          ),
          value: value.value,
          raw: segment.slice(rawStart, rawEnd)
        });
        item = value.next;
      }
      lastClose = close;
      cursor = close + 1;
    }
    if (tokens[cursor] && tokens[cursor].value !== ';') {
      throw new Error('Edit complex attribute statements in DOT');
    }
    return {
      base: segment.slice(0, tokens[firstOpen].start).trimEnd(),
      semicolon: tokens[cursor]?.value === ';',
      attributes,
      lastClose
    };
  }

  function setParsedAttribute(parsed, name, value, decoded = value) {
    if (value === undefined) {
      parsed.attributes.delete(name);
      return;
    }
    parsed.attributes.set(name, {name, raw: value, value: decoded});
  }

  function numericAttribute(value, name, integer = false) {
    const source = value.trim();
    if (!source) return undefined;
    const number = Number(source);
    if (!Number.isFinite(number) || number < 0
      || (integer && !Number.isInteger(number))) {
      throw new Error(`${name} must be a non-negative number`);
    }
    return source;
  }

  function writeStatementAttributes(parsed) {
    const values = [...parsed.attributes.values()];
    const attributes = values.length
      ? ' [' + values.map((item) => {
          return `${item.nameRaw || item.name}=${item.raw}`;
        }).join(', ') + ']'
      : '';
    return parsed.base + attributes + (parsed.semicolon ? ';' : '');
  }

  function populateAttributeForm(selected) {
    const isNode = selected.kind === 'node';
    attributeForm.hidden = false;
    revealAttributeGroup(isNode ? 'node' : 'edge');
    attrChangeAll.checked = false;
    attrUseDefault.checked = false;
    const statement = editableStatement(selected.kind, selected.identity);
    try {
      const parsed = readStatementAttributes(statement);
      const get = (name) => parsed.attributes.get(name)?.value || '';
      const styles = get('style').split(',').map((value) => value.trim());
      attrLabel.value = get('label');
      attrColor.value = get('color');
      attrStyle.value = ['solid', 'dashed', 'dotted', 'bold', 'invis']
        .find((style) => styles.includes(style)) || '';
      const sourceShape = isNode ? get('shape') : '';
      attrShape.dataset.sourceShape = sourceShape;
      attrShape.value = nodeShapes.includes(sourceShape) ? sourceShape : '';
      attrFillcolor.value = isNode ? get('fillcolor') : '';
      attrPenwidth.value = isNode ? '' : get('penwidth');
      attrArrowhead.value = isNode ? '' : get('arrowhead');
      attrArrowtail.value = isNode ? '' : get('arrowtail');
      attrArrowsize.value = isNode ? '' : get('arrowsize');
      attrDir.value = isNode ? '' : get('dir');
      attrMinlen.value = isNode ? '' : get('minlen');
      attrWeight.value = isNode ? '' : get('weight');
      attrFontname.value = isNode ? '' : get('fontname');
      attrFontsize.value = isNode ? '' : get('fontsize');
      attrFontcolor.value = isNode ? '' : get('fontcolor');
    } catch (cause) {
      attributeForm.hidden = true;
      revealAttributeGroup('');
      sourceStatus.textContent = cause.message;
    }
  }

  function applyFormAttributes(parsed, kind) {
    const label = attrLabel.value;
    const color = attrColor.value.trim();
    const fillcolor = attrFillcolor.value.trim();
    const sourceShape = kind === 'node'
      ? attrShape.dataset.sourceShape || ''
      : '';
    const preserveSourceShape = Boolean(sourceShape && !attrShape.value);
    const shape = preserveSourceShape ? sourceShape : attrShape.value;
    const lineStyle = attrStyle.value;
    const lineStyles = [
      '', 'solid', 'dashed', 'dotted', 'bold', 'invis'
    ];
    const fontcolor = attrFontcolor.value.trim();
    if (!validColor(color) || !validColor(fillcolor)
      || !validColor(fontcolor)) {
      throw new Error('Colors must be names or six-digit hex values');
    }
    if ((!nodeShapes.includes(shape) && !preserveSourceShape)
      || !lineStyles.includes(lineStyle)
      || !arrowShapes.includes(attrArrowhead.value)
      || !arrowShapes.includes(attrArrowtail.value)
      || !edgeDirections.includes(attrDir.value)) {
      throw new Error('Unsupported attribute value');
    }
    setParsedAttribute(
      parsed,
      'label',
      label ? dotValueSource(label) : undefined,
      label
    );
    setParsedAttribute(
      parsed,
      'color',
      color ? dotValueSource(color, 40) : undefined,
      color
    );
    const oldStyles = (parsed.attributes.get('style')?.value || '')
      .split(',')
      .map((value) => value.trim())
      .filter(Boolean);
    const controlled = new Set(['solid', 'dashed', 'dotted', 'bold']);
    controlled.add('invis');
    if (kind === 'node') controlled.add('filled');
    const styles = oldStyles.filter((style) => !controlled.has(style));
    if (lineStyle) styles.push(lineStyle);
    if (kind === 'node') {
      const hadFillcolor = parsed.attributes.has('fillcolor');
      const keepFilled = fillcolor
        || (oldStyles.includes('filled') && !hadFillcolor);
      if (keepFilled) styles.push('filled');
      if (!preserveSourceShape) {
        setParsedAttribute(
          parsed,
          'shape',
          shape || undefined,
          shape
        );
      }
      setParsedAttribute(
        parsed,
        'fillcolor',
        fillcolor ? dotValueSource(fillcolor, 40) : undefined,
        fillcolor
      );
    } else {
      const penwidth = numericAttribute(
        attrPenwidth.value,
        'Pen width'
      );
      const arrowsize = numericAttribute(
        attrArrowsize.value,
        'Arrow size'
      );
      const minlen = numericAttribute(
        attrMinlen.value,
        'Minimum length',
        true
      );
      const weight = numericAttribute(
        attrWeight.value,
        'Weight',
        true
      );
      const fontsize = numericAttribute(
        attrFontsize.value,
        'Font size'
      );
      const edgeValues = [
        ['penwidth', penwidth],
        ['arrowhead', attrArrowhead.value || undefined],
        ['arrowtail', attrArrowtail.value || undefined],
        ['arrowsize', arrowsize],
        ['dir', attrDir.value || undefined],
        ['minlen', minlen],
        ['weight', weight],
        [
          'fontname',
          attrFontname.value
            ? dotValueSource(attrFontname.value, 80)
            : undefined,
          attrFontname.value
        ],
        ['fontsize', fontsize],
        [
          'fontcolor',
          fontcolor ? dotValueSource(fontcolor, 40) : undefined,
          fontcolor
        ]
      ];
      for (const [name, value, decoded = value] of edgeValues) {
        setParsedAttribute(parsed, name, value, decoded);
      }
    }
    const uniqueStyles = [...new Set(styles)];
    setParsedAttribute(
      parsed,
      'style',
      uniqueStyles.length
        ? dotValueSource(uniqueStyles.join(','), 80)
        : undefined,
      uniqueStyles.join(',')
    );
    return parsed;
  }

  function replaceStatementAttributes(source, statements, kind) {
    const unique = [...new Map(statements.map((statement) => {
      return [`${statement.start}:${statement.end}`, statement];
    })).values()].sort((left, right) => right.start - left.start);
    let result = source;
    for (const statement of unique) {
      const parsed = applyFormAttributes(
        readStatementAttributes(statement, result),
        kind
      );
      result = result.slice(0, statement.start)
        + writeStatementAttributes(parsed)
        + result.slice(statement.end);
    }
    return result;
  }

  function changeAllAttributes(source, kind) {
    const statements = dotStatements(source);
    if (kind === 'edge') {
      const edges = statements.filter((statement) => {
        return statement.kind === 'edge';
      });
      return replaceStatementAttributes(source, edges, kind);
    }
    const names = [...new Set(statements.flatMap((statement) => {
      return statement.nodeNames;
    }))];
    const explicit = new Map();
    for (const statement of statements) {
      if (statement.kind === 'node' && statement.nodeNames.length === 1) {
        explicit.set(statement.nodeNames[0], statement);
      }
    }
    let result = replaceStatementAttributes(
      source,
      [...explicit.values()],
      kind
    );
    for (const name of names.filter((name) => !explicit.has(name))) {
      const parsed = applyFormAttributes({
        base: dotIdSource(name),
        semicolon: false,
        attributes: new Map()
      }, kind);
      result = insertRootStatement(result, writeStatementAttributes(parsed));
    }
    return result;
  }

  function addAttributeDefault(source, kind) {
    const parsed = applyFormAttributes({
      base: kind,
      semicolon: false,
      attributes: new Map()
    }, kind);
    if (!parsed.attributes.size) return source;
    if (kind === 'node') {
      showNewNodeDefaultShape(parsed.attributes.get('shape')?.value || '');
    }
    return insertRootStatement(source, writeStatementAttributes(parsed));
  }

  // What Apply writes to: the single selection, or the edge two
  // selected nodes describe.  A prospective edge has no statement yet,
  // so `base` is the edge source insertRootStatement will write.
  function attributeTarget() {
    if (selectedItems.length === 1) {
      const selected = selectedItems[0];
      return {
        kind: selected.kind,
        identity: selected.identity,
        base: dotIdSource(selected.identity)
      };
    }
    const edge = edgeForSelectedNodes();
    if (!edge) throw new Error('Select one node or edge to edit');
    return {
      kind: 'edge',
      identity: edge.identity,
      base: dotIdSource(edge.tail)
        + ' ' + edge.operator + ' '
        + dotIdSource(edge.head)
    };
  }

  function applySelectedAttributes(event) {
    event.preventDefault();
    try {
      const target = attributeTarget();
      const originalSource = editor.getSource();
      let source = originalSource;
      if (attrChangeAll.checked) {
        source = changeAllAttributes(source, target.kind);
      } else {
        let statement = editableStatement(target.kind, target.identity);
        if (target.kind === 'edge' && statement?.edges.length > 1) {
          source = splitEdgeStatement(source, statement);
          statement = editableStatement(
            target.kind,
            target.identity,
            source
          );
        }
        const parsed = applyFormAttributes(
          statement
            ? readStatementAttributes(statement, source)
            : {
                base: target.base,
                semicolon: false,
                attributes: new Map()
              },
          target.kind
        );
        const replacement = writeStatementAttributes(parsed);
        source = statement
          ? source.slice(0, statement.start)
            + replacement
            + source.slice(statement.end)
          : insertRootStatement(source, replacement);
      }
      if (attrUseDefault.checked) {
        source = addAttributeDefault(source, target.kind);
      }
      applyVisualMutation(originalSource, source);
    } catch (cause) {
      mutationProblem(cause);
    }
  }

  function sourceRangeFor(kind, identity) {
    const statements = dotStatements(editor.getSource());
    if (kind === 'node') {
      const explicit = statements.find((statement) => {
        return statement.kind === 'node'
          && statement.nodeNames.includes(identity);
      });
      if (explicit) return explicit;
      return statements.find((statement) => {
        return statement.nodeNames.includes(identity);
      });
    }
    return statements.find((statement) => {
      return statement.kind === 'edge'
        && statement.edges.includes(identity);
    });
  }

  function selectSourceStatement(kind, identity) {
    const range = sourceRangeFor(kind, identity);
    if (!range) {
      sourceStatus.textContent = 'Source statement not found';
      return;
    }
    editor.selectRange(range.start, range.end, {focus: true, reveal: true});
    sourceStatus.textContent = `Selected ${kind}`;
  }

  function visualGroup(target) {
    const group = target?.closest?.('.node, .edge');
    if (!group || !currentSvg?.contains(group)) return undefined;
    return group;
  }

  // Selecting a node or an edge is the only thing that opens its
  // attributes; kind '' closes both groups.
  function revealAttributeGroup(kind) {
    nodeControls.hidden = kind !== 'node';
    edgeControls.hidden = kind !== 'edge';
  }

  function closeAttributes() {
    attributeForm.hidden = true;
    revealAttributeGroup('');
  }

  // The edge two selected nodes describe: the one already joining them,
  // or the one Apply would create.  The lookup ignores direction --
  // "connecting the two" is undirected, so selecting Alpha then Beta
  // finds an existing Beta -> Alpha and edits that.  Only a brand new
  // edge follows click order.
  function edgeForSelectedNodes() {
    if (selectedItems.length !== 2
      || selectedItems.some((item) => item.kind !== 'node')) {
      return undefined;
    }
    const [first, second] = selectedItems.map((item) => item.identity);
    let operator;
    let statements;
    try {
      const source = editor.getSource();
      operator = graphBody(source).operator;
      statements = dotStatements(source);
    } catch (cause) {
      return undefined;
    }
    const joining = (tail, head) => {
      const identity = tail + operator + head;
      const found = statements.some((statement) => {
        return statement.kind === 'edge'
          && statement.edges.includes(identity);
      });
      return found ? identity : undefined;
    };
    const forward = joining(first, second);
    const backward = forward ? undefined : joining(second, first);
    const existing = forward || backward;
    return {
      identity: existing || first + operator + second,
      tail: backward ? second : first,
      head: backward ? first : second,
      operator,
      exists: Boolean(existing)
    };
  }

  function clearVisualSelection() {
    for (const selected of selectedItems) {
      selected.element.classList.remove('is-selected');
      selected.element.removeAttribute('aria-current');
    }
    selectedItems = [];
    inspector.hidden = true;
    attributeForm.hidden = true;
    revealAttributeGroup('');
    drawEdge.disabled = true;
    selectionKind.textContent = '';
    selectionId.textContent = '';
  }

  function refreshVisualSelection() {
    drawEdge.disabled = selectedItems.length !== 2
      || selectedItems.some((item) => item.kind !== 'node');
    deleteSelection.disabled = selectedItems.length !== 1;
    if (!selectedItems.length) {
      inspector.hidden = true;
      closeAttributes();
      return;
    }
    inspector.hidden = false;
    if (selectedItems.length > 2) {
      // Unreachable while the selection caps at two; correct if it moves.
      selectionKind.textContent = 'Nodes';
      selectionId.textContent = selectedItems
        .map((item) => item.identity)
        .join(', ');
      closeAttributes();
      return;
    }
    if (selectedItems.length === 2) {
      const edge = edgeForSelectedNodes();
      if (!edge) {
        selectionKind.textContent = 'Nodes';
        selectionId.textContent = selectedItems
          .map((item) => item.identity)
          .join(' -> ');
        closeAttributes();
        return;
      }
      selectionKind.textContent = edge.exists ? 'Edge' : 'New edge';
      selectionId.textContent = edge.identity;
      populateAttributeForm({kind: 'edge', identity: edge.identity});
      return;
    }
    const selected = selectedItems[0];
    selectionKind.textContent = selected.kind === 'node' ? 'Node' : 'Edge';
    selectionId.textContent = selected.identity;
    populateAttributeForm(selected);
  }

  function selectVisualElement(group, additive = false) {
    const title = group.querySelector(':scope > title');
    if (!title) return;
    const kind = group.classList.contains('node') ? 'node' : 'edge';
    const identity = title.textContent;
    const existing = selectedItems.findIndex((item) => {
      return item.element === group;
    });
    if (additive && kind === 'node' && existing >= 0) {
      const removed = selectedItems.splice(existing, 1)[0];
      removed.element.classList.remove('is-selected');
      removed.element.removeAttribute('aria-current');
      refreshVisualSelection();
      return;
    }
    if (!additive || kind !== 'node'
      || selectedItems.some((item) => item.kind !== 'node')) {
      clearVisualSelection();
    } else if (selectedItems.length >= 2) {
      const removed = selectedItems.pop();
      removed.element.classList.remove('is-selected');
      removed.element.removeAttribute('aria-current');
    }
    if (!selectedItems.some((item) => item.element === group)) {
      const selected = {element: group, kind, identity};
      selectedItems.push(selected);
      group.classList.add('is-selected');
      group.setAttribute('aria-current', 'true');
    }
    refreshVisualSelection();
    selectSourceStatement(kind, identity);
  }

  //  urui has already taken the edit into the tab; graph-viz only drops
  //  what the edit made stale and schedules the render.
  function editorChanged() {
    clearVisualSelection();
    error.hidden = true;
    setEditorProblem();
    if (autoRender.checked) {
      queueRender();
    } else {
      invalidateRender();
      clearTimeout(renderTimer);
      sourceStatus.textContent = 'Changed';
    }
  }

  function clamp(value, minimum, maximum) {
    return Math.max(minimum, Math.min(maximum, value));
  }

  function applyView() {
    if (!currentSvg) return;
    const transform = `translate(${view.x}px, ${view.y}px) `
      + `scale(${view.scale})`;
    currentSvg.style.transform = transform;
    queueSaveSession();
  }

  function zoomAtCenter(factor) {
    if (!currentSvg || svgShowingSource()) return;
    const bounds = preview.getBoundingClientRect();
    const centerX = bounds.width / 2;
    const centerY = bounds.height / 2;
    const graphX = (centerX - view.x) / view.scale;
    const graphY = (centerY - view.y) / view.scale;
    const nextScale = clamp(view.scale * factor, minScale, maxScale);
    view.x = centerX - graphX * nextScale;
    view.y = centerY - graphY * nextScale;
    view.scale = nextScale;
    applyView();
  }

  function fitToWindow() {
    if (!currentSvg) return;
    const bounds = preview.getBoundingClientRect();
    const availableWidth = Math.max(1, bounds.width - 48);
    const availableHeight = Math.max(1, bounds.height - 48);
    view.scale = clamp(Math.min(
      availableWidth / graphSize.width,
      availableHeight / graphSize.height
    ), minScale, maxScale);
    view.x = (bounds.width - graphSize.width * view.scale) / 2;
    view.y = (bounds.height - graphSize.height * view.scale) / 2;
    applyView();
  }

  function resetGraphView() {
    if (!currentSvg) return;
    const bounds = preview.getBoundingClientRect();
    view.scale = 1;
    view.x = Math.max(16, (bounds.width - graphSize.width) / 2);
    view.y = Math.max(16, (bounds.height - graphSize.height) / 2);
    applyView();
  }

  function parseSvg(source) {
    const parsed = new DOMParser().parseFromString(source, 'image/svg+xml');
    if (parsed.querySelector('parsererror')) {
      throw new Error('invalid SVG response');
    }
    const svg = parsed.documentElement;
    if (svg.localName !== 'svg'
      || svg.namespaceURI !== 'http://www.w3.org/2000/svg') {
      throw new Error('response is not SVG');
    }
    const forbidden = 'script, foreignObject, iframe, object, embed, link';
    if (svg.querySelector(forbidden)) {
      throw new Error('unsafe SVG response');
    }
    const elements = [svg, ...svg.querySelectorAll('*')];
    for (const element of elements) {
      for (const attribute of element.attributes) {
        const name = attribute.name.toLowerCase();
        const value = attribute.value.trim().toLowerCase();
        if (name.startsWith('on') || value.includes('javascript:')) {
          throw new Error('unsafe SVG attribute');
        }
        if (attribute.localName === 'href' && !value.startsWith('#')) {
          throw new Error('external SVG reference');
        }
      }
    }
    return svg;
  }

  function installSvg(source) {
    const svg = document.importNode(parseSvg(source), true);
    const box = svg.viewBox.baseVal;
    if (!box || box.width <= 0 || box.height <= 0) {
      throw new Error('SVG has no usable view box');
    }
    graphSize = {width: box.width, height: box.height};
    svg.style.width = `${box.width}px`;
    svg.style.height = `${box.height}px`;
    svg.setAttribute('role', 'img');
    const title = svg.querySelector(':scope > title');
    if (title) {
      if (!title.id) title.id = 'graph-viz-title';
      svg.setAttribute('aria-labelledby', title.id);
    } else {
      svg.setAttribute('aria-label', 'Rendered graph');
    }
    for (const group of svg.querySelectorAll('.node, .edge')) {
      const itemTitle = group.querySelector(':scope > title');
      const kind = group.classList.contains('node') ? 'Node' : 'Edge';
      group.setAttribute('role', 'button');
      group.setAttribute('tabindex', '0');
      if (itemTitle) {
        group.setAttribute('aria-label', `${kind} ${itemTitle.textContent}`);
      }
    }
    clearVisualSelection();
    currentSvg = svg;
    lastSvgSource = source;
    preview.replaceChildren(svg);
    const restoredView = pendingView;
    pendingView = undefined;
    requestAnimationFrame(() => {
      if (restoredView) {
        view = restoredView;
        applyView();
      } else {
        fitToWindow();
      }
    });
  }

  function queueRender() {
    invalidateRender();
    clearTimeout(renderTimer);
    sourceStatus.textContent = 'Waiting';
    renderTimer = setTimeout(render, renderDelay);
  }

  function renderNow() {
    invalidateRender();
    clearTimeout(renderTimer);
    render();
  }

  //  A draft DOT tab renders to `Preview`; a saved one to its name.
  function renderedSvgLabel(dotTab) {
    if (!dotTab?.path) return 'Preview';
    if (dotTab.label.endsWith('.dot')) {
      return `${dotTab.label.slice(0, -4)}.svg`;
    }
    return `${dotTab.label}.svg`;
  }

  //  The SVG a render produced lands in the tab rendered from the same DOT
  //  tab, else in an empty draft, else in a new one, and is shown.
  function installRenderedSvg(source, dotTabId) {
    const tabs = docs.list('svg');
    let tab = tabs.find((item) => item.sourceDotId === dotTabId)
      || tabs.find((item) => !item.text && !item.path && !item.sourceDotId);
    if (!tab) tab = docs.create('svg', {text: '', activate: false});
    //  a first drawing into an empty tab takes the view the session saved
    const restoredView = !tab.text && !tab.sourceDotId
      ? pendingView
      : undefined;
    //  an active tab is redrawn by the update; selecting it again would
    //  draw it twice and fit away the restored view
    const wasActive = activeSvgTab()?.id === tab.id;
    pendingView = restoredView;
    docs.update('svg', tab.id, {
      text: source,
      label: renderedSvgLabel(docs.get('dot', dotTabId)),
      fields: {
        editBaseSource: source,
        sourceDotId: dotTabId,
        view: restoredView,
        display: 'preview'
      }
    });
    syncSvgSourceRef(tab, source);
    if (!wasActive) docs.select('svg', tab.id);
  }

  function insertTemplate() {
    const source = templates[template.value];
    if (!source) return;
    editor.setSource(source, {
      history: 'undoable',
      selection: {start: 0, end: 0}
    });
    template.value = '';
    editor.focus();
  }

  function handleShortcut() {
    //  `help` and `settings` are urui's: it draws both dialogs
    for (const [command, handler] of Object.entries({
      render: renderNow,
      'fit-view': fitToWindow,
      'reset-view': resetGraphView
    })) runtime.shortcuts.register(command, handler);
  }

  async function render() {
    const uid = latestRequestUid = ++requestUid;
    const dotTabId = activeDotTab()?.id;
    const source = editor.getSource();
    try {
      validateSource(source);
    } catch (cause) {
      showClientProblem(String(cause));
      sourceStatus.textContent = 'Too large';
      button.disabled = false;
      return;
    }
    if (!source.trim()) {
      installRenderedSvg('', dotTabId);
      error.hidden = true;
      setEditorProblem();
      setPreviewControls(false);
      setState('empty', 'Empty');
      sourceStatus.textContent = 'Ready';
      button.disabled = false;
      return;
    }
    const replacingSvg = docs.list('svg').find((tab) => {
      return tab.sourceDotId === dotTabId;
    });
    if (replacingSvg && svgTabEdited(replacingSvg)
      && !await runtime.confirm('replace', {
        message: `Replace edited SVG in ${replacingSvg.label}?`
      })) {
      sourceStatus.textContent = 'Ready';
      button.disabled = false;
      return;
    }
    //  a newer render may have started while the question was open
    if (uid !== latestRequestUid) return;
    button.disabled = true;
    sourceStatus.textContent = 'Rendering';
    error.textContent = '';
    error.hidden = true;
    setState('loading', 'Loading');
    try {
      const response = await fetch('/apps/graph-viz/render', {
        method: 'POST',
        headers: {
          'content-type': 'text/vnd.graphviz',
          'x-graph-viz-request': String(uid)
        },
        body: source
      });
      const body = await response.text();
      if (uid !== latestRequestUid) return;
      if (!response.ok) {
        let problem;
        try {
          problem = JSON.parse(body);
        } catch (_) {
          problem = {
            kind: 'request',
            message: body || `Request failed (${response.status})`
          };
        }
        showProblem(problem);
        return;
      }
      const contentType = response.headers.get('content-type') || '';
      if (!contentType.startsWith('image/svg+xml')) {
        showProblem({kind: 'request', message: 'Invalid SVG response'});
        return;
      }
      try {
        installRenderedSvg(body, dotTabId);
      } catch (_) {
        showProblem({kind: 'request', message: 'Invalid SVG response'});
        return;
      }
      setEditorProblem();
      setPreviewControls(true);
      setState('ready', 'Rendered');
    } catch (cause) {
      if (uid !== latestRequestUid) return;
      error.textContent = String(cause);
      error.hidden = false;
      setState('disconnected', 'Disconnected');
    } finally {
      if (uid === latestRequestUid) {
        button.disabled = false;
        sourceStatus.textContent = 'Ready';
      }
    }
  }

  function bootGraphViz() {
  button.addEventListener('click', renderNow);
  addNode.addEventListener('click', addVisualNode);
  drawEdge.addEventListener('click', drawSelectedEdge);
  deleteSelection.addEventListener('click', deleteSelectedItem);
  attributeForm.addEventListener('submit', applySelectedAttributes);
  attrShape.addEventListener('change', () => {
    attrShape.dataset.sourceShape = '';
  });
  newNodeCategory.addEventListener('change', populateNewNodeShapes);
  newNodeShape.addEventListener('change', () => {
    inheritNewNodeShape = false;
  });
  newNodeName.addEventListener('keydown', (event) => {
    if (event.key !== 'Enter') return;
    event.preventDefault();
    addVisualNode();
  });
  template.addEventListener('change', insertTemplate);
  autoRender.addEventListener('change', () => {
    queueSaveSession();
    if (autoRender.checked) {
      queueRender();
    } else {
      invalidateRender();
      clearTimeout(renderTimer);
    }
  });
  zoomOut.addEventListener('click', () => zoomAtCenter(1 / 1.25));
  zoomIn.addEventListener('click', () => zoomAtCenter(1.25));
  fullscreenZoomOut.addEventListener(
    'click',
    () => zoomAtCenter(1 / 1.25)
  );
  fullscreenZoomIn.addEventListener('click', () => zoomAtCenter(1.25));
  fit.addEventListener('click', fitToWindow);
  resetView.addEventListener('click', resetGraphView);
  clearSelection.addEventListener('click', () => {
    clearVisualSelection();
    preview.focus();
  });

  preview.addEventListener('click', (event) => {
    const group = visualGroup(event.target);
    if (group) {
      selectVisualElement(
        group,
        event.shiftKey || event.metaKey || (!isMac && event.ctrlKey)
      );
    } else if (event.target === preview || event.target === currentSvg) {
      clearVisualSelection();
    }
  });

  // Attributes close on any click outside them, except a click that
  // selects another node or edge -- the preview listener above has
  // already re-populated the form by the time this runs.
  document.addEventListener('click', (event) => {
    if (!selectedItems.length) return;
    if (inspector.contains(event.target)) return;
    if (visualGroup(event.target)) return;
    clearVisualSelection();
  });

  preview.addEventListener('keydown', (event) => {
    const group = visualGroup(event.target);
    if (!group || (event.key !== 'Enter' && event.key !== ' ')) return;
    event.preventDefault();
    selectVisualElement(group, event.shiftKey);
  });

  preview.addEventListener('wheel', (event) => {
    if (!currentSvg) return;
    event.preventDefault();
    const bounds = preview.getBoundingClientRect();
    const pointerX = event.clientX - bounds.left;
    const pointerY = event.clientY - bounds.top;
    const graphX = (pointerX - view.x) / view.scale;
    const graphY = (pointerY - view.y) / view.scale;
    const nextScale = clamp(
      view.scale * Math.exp(-event.deltaY * 0.001),
      minScale,
      maxScale
    );
    view.x = pointerX - graphX * nextScale;
    view.y = pointerY - graphY * nextScale;
    view.scale = nextScale;
    applyView();
  }, {passive: false});

  preview.addEventListener('pointerdown', (event) => {
    if (!currentSvg || event.button !== 0) return;
    if (visualGroup(event.target)) return;
    event.preventDefault();
    panPoint = {x: event.clientX, y: event.clientY};
    preview.setPointerCapture(event.pointerId);
    preview.classList.add('is-panning');
  });

  preview.addEventListener('pointermove', (event) => {
    if (!panPoint || !preview.hasPointerCapture(event.pointerId)) return;
    view.x += event.clientX - panPoint.x;
    view.y += event.clientY - panPoint.y;
    panPoint = {x: event.clientX, y: event.clientY};
    applyView();
  });

  function endPan(event) {
    if (!preview.hasPointerCapture(event.pointerId)) return;
    preview.releasePointerCapture(event.pointerId);
    preview.classList.remove('is-panning');
    panPoint = undefined;
  }

  preview.addEventListener('pointerup', endPan);
  preview.addEventListener('pointercancel', endPan);

  handleShortcut();
  //  a control's tooltip with urui's ` (Ctrl-S)` suffix removed
  const withoutChord = (button) => {
    const keys = button.getAttribute('aria-keyshortcuts');
    const first = keys ? keys.split(' ')[0] : null;
    const title = button.title || '';
    return first && title.endsWith(`(${first})`)
      ? title.slice(0, title.lastIndexOf('(')).trim()
      : title;
  };
  for (const id of ['dot-save', 'svg-save']) {
    const saveButton = document.querySelector(`#${id}`);
    const saveIcon = document.createElement('span');
    saveIcon.classList.add('save-icon');
    saveIcon.setAttribute('aria-hidden', 'true');
    saveButton.setAttribute('aria-label', withoutChord(saveButton));
    saveButton.classList.add('icon-button');
    saveButton.replaceChildren(saveIcon);
  }
  document.addEventListener('fullscreenchange', refitAfterFullscreen);
  newNodeCategory.value = 'basic-shapes';
  populateNewNodeShapes();
  populateAttributeShapes();
  //  the runtime validates the record and applies its own slots, the
  //  document stores' included; only graph-viz's two come back here,
  //  before the stores start
  runtime.start((savedSession) => {
    if (!savedSession) {
      applyTheme('system', false);
      return;
    }
    autoRender.checked = savedSession['preferences.autoRender'];
    pendingView = savedSession.view;
  });
  //  The accessible name is the action, without the binding urui
  //  appends to the tooltip: a key belongs in aria-keyshortcuts, which
  //  urui also sets, and a screen reader announces it from there.
  for (const id of ['dot-copy', 'svg-copy']) {
    const copyButton = document.querySelector(`#${id}`);
    copyButton.setAttribute('aria-label', withoutChord(copyButton));
  }
  editor = docs.editor('dot');
  svgEditor = docs.editor('svg');
  editor.onChange(editorChanged);
  svgEditor.onChange(() => {
    syncSvgSourceRef(activeSvgTab(), svgEditor.getSource());
  });
  document.querySelector('#svg-ref').addEventListener('click', (event) => {
    if (!svgShowingSource()) return;
    const tab = activeSvgTab();
    if (!tab) return;
    event.preventDefault();
    event.stopImmediatePropagation();
    openSvgSourceRef(tab, svgEditor.getSource());
  }, true);
  const svgTabs = document.querySelector('#preview-pane-document-tabs');
  svgTabs.addEventListener('dragstart', (event) => {
    const wrapper = event.target.closest?.('.document-tab-control');
    const control = wrapper?.querySelector('[data-document-tab]');
    const tab = docs.get('svg', control?.dataset.documentTab);
    if (!tab || tab.display !== 'source') {
      draggedSvgSource = undefined;
      return;
    }
    const text = tab.id === activeSvgTab()?.id
      ? svgEditor.getSource()
      : tab.text;
    draggedSvgSource = {tab, text};
  }, true);
  svgTabs.addEventListener('dragend', () => {
    draggedSvgSource = undefined;
  }, true);
  explorerPane.addEventListener('drop', (event) => {
    if (!draggedSvgSource) return;
    event.preventDefault();
    event.stopImmediatePropagation();
    openSvgSourceRef(draggedSvgSource.tab, draggedSvgSource.text);
    draggedSvgSource = undefined;
  }, true);
  if (window.__GVIZ_BROWSER_TEST__) {
    window.__GVIZ_EDITOR_TEST__ = editor;
    window.__GVIZ_SVG_EDITOR_TEST__ = svgEditor;
  }
  if (autoRender.checked) render();
  }

  window.urui.boot({
    onReady: bootGraphViz,
    editor: {primary: () => editor, secondary: () => svgEditor},
    explorer: {show: setExplorerView, openDocs: openDocsTab},
    dialog: {help: setHelpOpen},
    session: {save: saveSession, queue: queueSaveSession},
    shortcuts: runtime.shortcuts,
    layout: {
      paneWidth: runtime.layout.paneWidth,
      explorerWidth: runtime.layout.explorerWidth
    },
    problem: {show: showProblem, clear: setEditorProblem}
  });
  '''
::
++  error-json
  |=  =err:gviz
  ^-  json
  ?-    -.err
      %parse
    %-  pairs:enjs:format
    :~  ['kind' s+'parse']
        ['line' n+(scot %ud line.err)]
        ['column' n+(scot %ud col.err)]
        ['message' s+msg.err]
    ==
  ::
      %unsupported-engine
    %-  pairs:enjs:format
    :~  ['kind' s+'unsupported-engine']
        ['engine' s+(scot %tas engine.err)]
        ['message' s+'unsupported engine']
    ==
  ::
      %unsupported-format
    %-  pairs:enjs:format
    :~  ['kind' s+'unsupported-format']
        ['format' s+(scot %tas format.err)]
        ['message' s+'unsupported format']
    ==
  ::
      %unsupported-feature
    %-  pairs:enjs:format
    ~[['kind' s+'unsupported-feature'] ['message' s+msg.err]]
  ::
      %layout
    %-  pairs:enjs:format
    ~[['kind' s+'layout'] ['message' s+msg.err]]
  ==
::
++  error-text
  |=  =err:gviz
  ^-  @t
  (en:json:html (error-json err))
--
