type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderButton = props => Udupi.Button.render(props)

let variantButtons = [
  Udupi.Button.make(~children="Primary", ~variant=Udupi.Button.Primary),
  Udupi.Button.make(~children="Secondary", ~variant=Udupi.Button.Secondary),
  Udupi.Button.make(~children="Danger", ~variant=Udupi.Button.Danger),
]

let shapeButtons = [
  Udupi.Button.make(~children="Solid", ~shape=Udupi.Shape.Solid),
  Udupi.Button.make(~children="Soft", ~shape=Udupi.Shape.Soft),
  Udupi.Button.make(~children="Outline", ~shape=Udupi.Shape.Outline),
  Udupi.Button.make(~children="Text", ~shape=Udupi.Shape.Text),
]

let sizeButtons = [
  Udupi.Button.make(~children="Default", ~size=Udupi.Size.Default),
  Udupi.Button.make(~children="Small", ~size=Udupi.Size.Small),
  Udupi.Button.make(~children="Medium", ~size=Udupi.Size.Medium),
  Udupi.Button.make(~children="Large", ~size=Udupi.Size.Large),
]

let radiusButtons = [
  Udupi.Button.make(~children="Default", ~radius=Udupi.Radius.Default),
  Udupi.Button.make(~children="Round", ~radius=Udupi.Radius.Round),
  Udupi.Button.make(~children="Pill", ~radius=Udupi.Radius.Pill),
  Udupi.Button.make(~children="None", ~radius=Udupi.Radius.None),
]

let icon = name => Udupi.Icon.render(Udupi.Icon.make(~name, ~weight=Udupi.Icon.Weight.Bold))

let iconOnlyButtons = [
  Udupi.Button.make(
    ~children=icon("magnifying-glass"),
    ~variant=Udupi.Button.Secondary,
    ~shape=Udupi.Shape.Outline,
    ~attributes=Dict.fromArray([("aria-label", "Search")]),
  ),
  Udupi.Button.make(
    ~children=icon("plus"),
    ~variant=Udupi.Button.Primary,
    ~attributes=Dict.fromArray([("aria-label", "Add item")]),
  ),
  Udupi.Button.make(
    ~children=icon("trash"),
    ~variant=Udupi.Button.Danger,
    ~shape=Udupi.Shape.Soft,
    ~attributes=Dict.fromArray([("aria-label", "Delete")]),
  ),
]

let withIconButtons = [
  Udupi.Button.make(~children=icon("download-simple") ++ "Download", ~variant=Udupi.Button.Primary),
  Udupi.Button.make(
    ~children=icon("pencil-simple") ++ "Edit",
    ~variant=Udupi.Button.Secondary,
    ~shape=Udupi.Shape.Outline,
  ),
  Udupi.Button.make(
    ~children=icon("trash") ++ "Delete",
    ~variant=Udupi.Button.Danger,
    ~shape=Udupi.Shape.Soft,
  ),
]

let stateButtons = [
  Udupi.Button.make(
    ~children="Saving…",
    ~variant=Udupi.Button.Primary,
    ~attributes=Dict.fromArray([("data-state", "loading")]),
    ~disabled=true,
  ),
  Udupi.Button.make(~children="Submit form", ~kind=Udupi.Button.Submit, ~shape=Udupi.Shape.Outline),
  Udupi.Button.make(~children="Reset", ~kind=Udupi.Button.Reset, ~shape=Udupi.Shape.Text),
]

let renderAll = buttons => buttons->Array.map(renderButton)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("variants", renderAll(variantButtons))
render("shapes", renderAll(shapeButtons))
render("sizes", renderAll(sizeButtons))
render("radii", renderAll(radiusButtons))
render("icon-only", renderAll(iconOnlyButtons))
render("with-icon", renderAll(withIconButtons))
render("states", renderAll(stateButtons))
