type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderLink = props => Udupi.Link.render(props)

let heroLinks = [
  Udupi.Link.make(~children="View on GitHub", ~href="https://github.com", ~target="_blank"),
]

let variantLinks = [
  Udupi.Link.make(~children="Primary", ~variant=Udupi.Link.Primary, ~href="#"),
  Udupi.Link.make(~children="Secondary", ~variant=Udupi.Link.Secondary, ~href="#"),
  Udupi.Link.make(~children="Danger", ~variant=Udupi.Link.Danger, ~href="#"),
]

let shapeLinks = [
  Udupi.Link.make(~children="Solid", ~shape=Udupi.Shape.Solid, ~href="#"),
  Udupi.Link.make(~children="Soft", ~shape=Udupi.Shape.Soft, ~href="#"),
  Udupi.Link.make(~children="Outline", ~shape=Udupi.Shape.Outline, ~href="#"),
  Udupi.Link.make(~children="Text", ~shape=Udupi.Shape.Text, ~href="#"),
]

let sizeLinks = [
  Udupi.Link.make(~children="Default", ~size=Udupi.Size.Default, ~href="#"),
  Udupi.Link.make(~children="Small", ~size=Udupi.Size.Small, ~href="#"),
  Udupi.Link.make(~children="Medium", ~size=Udupi.Size.Medium, ~href="#"),
  Udupi.Link.make(~children="Large", ~size=Udupi.Size.Large, ~href="#"),
]

let radiusLinks = [
  Udupi.Link.make(~children="Default", ~radius=Udupi.Radius.Default, ~href="#"),
  Udupi.Link.make(~children="Round", ~radius=Udupi.Radius.Round, ~href="#"),
  Udupi.Link.make(~children="Pill", ~radius=Udupi.Radius.Pill, ~href="#"),
  Udupi.Link.make(~children="None", ~radius=Udupi.Radius.None, ~href="#"),
]

let icon = name => Udupi.Icon.render(Udupi.Icon.make(~name, ~weight=Udupi.Icon.Weight.Bold))

let iconOnlyLinks = [
  Udupi.Link.make(
    ~children=icon("github-logo"),
    ~variant=Udupi.Link.Secondary,
    ~shape=Udupi.Shape.Outline,
    ~href="https://github.com",
    ~target="_blank",
    ~ariaLabel="View on GitHub",
  ),
  Udupi.Link.make(
    ~children=icon("arrow-square-out"),
    ~variant=Udupi.Link.Primary,
    ~href="https://example.com",
    ~target="_blank",
    ~ariaLabel="Open in new tab",
  ),
  Udupi.Link.make(
    ~children=icon("trash"),
    ~variant=Udupi.Link.Danger,
    ~shape=Udupi.Shape.Soft,
    ~href="#",
    ~ariaLabel="Delete",
  ),
]

let withIconLinks = [
  Udupi.Link.make(
    ~children=icon("github-logo") ++ "View on GitHub",
    ~variant=Udupi.Link.Primary,
    ~href="https://github.com",
    ~target="_blank",
  ),
  Udupi.Link.make(
    ~children=icon("download-simple") ++ "Download",
    ~variant=Udupi.Link.Secondary,
    ~shape=Udupi.Shape.Outline,
    ~href="#",
  ),
  Udupi.Link.make(
    ~children=icon("arrow-square-out") ++ "External",
    ~shape=Udupi.Shape.Text,
    ~href="https://example.com",
    ~target="_blank",
  ),
]

let stateLinks = [
  Udupi.Link.make(~children="Disabled", ~variant=Udupi.Link.Secondary, ~href="#", ~disabled=true),
  Udupi.Link.make(
    ~children="External",
    ~shape=Udupi.Shape.Outline,
    ~href="https://example.com",
    ~target="_blank",
  ),
]

let renderAll = links => links->Array.map(renderLink)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-link", renderAll(heroLinks))
render("variants", renderAll(variantLinks))
render("shapes", renderAll(shapeLinks))
render("sizes", renderAll(sizeLinks))
render("radii", renderAll(radiusLinks))
render("icon-only", renderAll(iconOnlyLinks))
render("with-icon", renderAll(withIconLinks))
render("states", renderAll(stateLinks))
