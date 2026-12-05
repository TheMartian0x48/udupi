type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderCheckbox = props => Udupi.Checkbox.render(props)

let heroCheckboxes = [Udupi.Checkbox.make(~label="Accept terms and conditions", ~checked=true)]

let stateCheckboxes = [
  Udupi.Checkbox.make(~label="Unchecked"),
  Udupi.Checkbox.make(~label="Checked", ~checked=true),
  Udupi.Checkbox.make(~label="Indeterminate", ~indeterminate=true),
  Udupi.Checkbox.make(~label="Disabled", ~disabled=true),
  Udupi.Checkbox.make(~label="Disabled checked", ~checked=true, ~disabled=true),
]

let errorCheckboxes = [Udupi.Checkbox.make(~label="Must be accepted", ~error=true, ~required=true)]

let radiusCheckboxes = [
  Udupi.Checkbox.make(~label="Default radius"),
  Udupi.Checkbox.make(~label="No radius", ~radius=Udupi.Checkbox.NoRadius),
]

let renderAll = checkboxes => checkboxes->Array.map(renderCheckbox)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-checkbox", renderAll(heroCheckboxes))
render("states", renderAll(stateCheckboxes))
render("errors", renderAll(errorCheckboxes))
render("radii", renderAll(radiusCheckboxes))
