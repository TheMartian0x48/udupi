type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let heroMarkup =
  Udupi.Label.render(Udupi.Label.make(~for_="hero-email", ~required=true), "Email address") ++
  Udupi.Textarea.render(
    Udupi.Textarea.make(~id="hero-email", ~placeholder="you@example.com", ~rows=1),
  )

let states =
  [
    Udupi.Label.render(Udupi.Label.make(~for_="field-name"), "Name"),
    Udupi.Label.render(Udupi.Label.make(~for_="field-required", ~required=true), "Full name"),
    Udupi.Label.render(Udupi.Label.make(~for_="field-disabled", ~disabled=true), "Disabled field"),
  ]
  ->Array.map(label => `<div>${label}</div>`)
  ->Array.join("")

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-label", heroMarkup)
render("states", states)
