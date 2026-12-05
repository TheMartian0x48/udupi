type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderTooltip = props => Udupi.Tooltip.render(props)

let trigger = label =>
  Udupi.Button.render(Udupi.Button.make(~children=label, ~shape=Udupi.Shape.Outline))

let heroTooltips = [
  Udupi.Tooltip.make(
    ~children=trigger("Hover me"),
    ~content="A typed ReScript tooltip",
    ~position=Udupi.Position.Top,
  ),
]

let positionTooltips = [
  Udupi.Tooltip.make(
    ~children=trigger("Top"),
    ~content="Top tooltip",
    ~position=Udupi.Position.Top,
  ),
  Udupi.Tooltip.make(
    ~children=trigger("Bottom"),
    ~content="Bottom tooltip",
    ~position=Udupi.Position.Bottom,
  ),
  Udupi.Tooltip.make(
    ~children=trigger("Left"),
    ~content="Left tooltip",
    ~position=Udupi.Position.Left,
  ),
  Udupi.Tooltip.make(
    ~children=trigger("Right"),
    ~content="Right tooltip",
    ~position=Udupi.Position.Right,
  ),
]

let stateTooltips = [
  Udupi.Tooltip.make(
    ~children=trigger("Square corners"),
    ~content="No border radius",
    ~radius=Udupi.Tooltip.NoRadius,
  ),
  Udupi.Tooltip.make(
    ~children=trigger("With aria wiring"),
    ~content="Describes the trigger",
    ~id="wired-tooltip",
  ),
]

let renderAll = tooltips => tooltips->Array.map(renderTooltip)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-tooltip", renderAll(heroTooltips))
render("positions", renderAll(positionTooltips))
render("states", renderAll(stateTooltips))
