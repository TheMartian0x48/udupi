type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

let heroDivider = Udupi.Divider.make()

let variantHtml =
  [
    "<p>Section one content.</p>",
    Udupi.Divider.render(Udupi.Divider.make()),
    "<p>Section two content.</p>",
  ]->Array.join("")

let labelledHtml =
  [
    "<p>Section one content.</p>",
    Udupi.Divider.render(Udupi.Divider.make(~label="OR")),
    "<p>Section two content.</p>",
  ]->Array.join("")

let verticalHtml =
  [
    "<span>Left</span>",
    Udupi.Divider.render(Udupi.Divider.make(~variant=Udupi.Divider.Vertical)),
    "<span>Right</span>",
  ]->Array.join("")

let toolbarButton = label =>
  Udupi.Button.render(
    Udupi.Button.make(~children=label, ~variant=Udupi.Button.Primary, ~shape=Udupi.Shape.Text),
  )

let toolbarDivider = Udupi.Divider.render(Udupi.Divider.make(~variant=Udupi.Divider.Vertical))

let toolbarBadge = Udupi.Badge.render(
  Udupi.Badge.make(~children="Draft", ~variant=Udupi.Badge.Secondary, ~shape=Udupi.Shape.Soft),
)

let toolbarHtml = `<div class="demo-row">${[
    toolbarButton("Bold"),
    toolbarButton("Italic"),
    toolbarDivider,
    toolbarButton("Link"),
    toolbarButton("Image"),
    toolbarDivider,
    toolbarBadge,
  ]->Array.join(" ")}</div>`

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

render("source-link", Udupi.Link.render(sourceLink))
render("hero-divider", Udupi.Divider.render(heroDivider))
render("horizontal", variantHtml)
render("labelled", labelledHtml)
render("vertical", verticalHtml)
render("toolbar", toolbarHtml)
