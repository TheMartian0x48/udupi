type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderTextarea = props => Udupi.Textarea.render(props)

let heroTextareas = [Udupi.Textarea.make(~placeholder="Tell us what's on your mind...", ~rows=4)]

let stateTextareas = [
  Udupi.Textarea.make(~placeholder="Default", ~rows=3),
  Udupi.Textarea.make(~value="This field has an error.", ~rows=3, ~error=true),
  Udupi.Textarea.make(~value="This field is disabled.", ~rows=3, ~disabled=true),
  Udupi.Textarea.make(~placeholder="Square corners", ~rows=3, ~radius=Udupi.Textarea.NoRadius),
]

let renderAll = textareas => textareas->Array.map(renderTextarea)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-textarea", renderAll(heroTextareas))
render("states", renderAll(stateTextareas))
