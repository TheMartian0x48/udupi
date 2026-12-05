type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderSwitch = props => Udupi.Switch.render(props)

let heroSwitches = [
  Udupi.Switch.make(
    ~label="Enable notifications",
    ~description="Get notified about activity in real time.",
    ~checked=true,
  ),
]

let stateSwitches = [
  Udupi.Switch.make(~label="Off"),
  Udupi.Switch.make(~label="On", ~checked=true),
  Udupi.Switch.make(~label="Disabled", ~disabled=true),
  Udupi.Switch.make(~label="Disabled on", ~checked=true, ~disabled=true),
]

let errorSwitches = [Udupi.Switch.make(~label="Must be enabled", ~error=true, ~required=true)]

let sizeSwitches = [
  Udupi.Switch.make(~label="Default", ~checked=true),
  Udupi.Switch.make(~label="Small", ~size=Udupi.Size.Small, ~checked=true),
  Udupi.Switch.make(~label="Medium", ~size=Udupi.Size.Medium, ~checked=true),
  Udupi.Switch.make(~label="Large", ~size=Udupi.Size.Large, ~checked=true),
]

let renderAll = switches => switches->Array.map(renderSwitch)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-switch", renderAll(heroSwitches))
render("states", renderAll(stateSwitches))
render("errors", renderAll(errorSwitches))
render("sizes", renderAll(sizeSwitches))
