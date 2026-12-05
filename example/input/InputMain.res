type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderInput = props => Udupi.Input.render(props)

let heroInputs = [Udupi.Input.make(~placeholder="you@example.com", ~type_=Udupi.Input.Email)]

let stateInputs = [
  Udupi.Input.make(~placeholder="Text", ~type_=Udupi.Input.Text),
  Udupi.Input.make(~placeholder="Email", ~type_=Udupi.Input.Email),
  Udupi.Input.make(~placeholder="Password", ~type_=Udupi.Input.Password),
  Udupi.Input.make(~placeholder="Number", ~type_=Udupi.Input.Number),
  Udupi.Input.make(~value="Invalid value", ~error=true),
  Udupi.Input.make(~value="Disabled field", ~disabled=true),
  Udupi.Input.make(~placeholder="Square corners", ~radius=Udupi.Input.NoRadius),
]

let renderAll = inputs => inputs->Array.map(renderInput)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-input", renderAll(heroInputs))
render("states", renderAll(stateInputs))
