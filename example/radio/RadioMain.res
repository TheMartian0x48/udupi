type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderRadio = props => Udupi.Radio.render(props)

let heroRadios = [
  Udupi.Radio.make(~name="hero", ~label="Email", ~checked=true),
  Udupi.Radio.make(~name="hero", ~label="SMS"),
]

let stateRadios = [
  Udupi.Radio.make(~name="states", ~label="Unchecked"),
  Udupi.Radio.make(~name="states", ~label="Checked", ~checked=true),
  Udupi.Radio.make(~name="states-disabled", ~label="Disabled", ~disabled=true),
  Udupi.Radio.make(
    ~name="states-disabled-checked",
    ~label="Disabled checked",
    ~checked=true,
    ~disabled=true,
  ),
]

let errorRadios = [
  Udupi.Radio.make(~name="plan", ~label="Choose a plan", ~error=true, ~required=true),
]

let renderAll = radios => radios->Array.map(renderRadio)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-radio", renderAll(heroRadios))
render("states", renderAll(stateRadios))
render("errors", renderAll(errorRadios))
