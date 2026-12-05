type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderBadge = props => Udupi.Badge.render(props)

let dotIconSvg = `<svg width="10" height="10" viewBox="0 0 10 10" fill="none"><circle cx="5" cy="5" r="4" fill="currentColor"/></svg>`

let variantBadges = [
  Udupi.Badge.make(~children="Primary", ~variant=Udupi.Badge.Primary),
  Udupi.Badge.make(~children="Secondary", ~variant=Udupi.Badge.Secondary),
  Udupi.Badge.make(~children="Success", ~variant=Udupi.Badge.Success),
  Udupi.Badge.make(~children="Warning", ~variant=Udupi.Badge.Warning),
  Udupi.Badge.make(~children="Danger", ~variant=Udupi.Badge.Danger),
  Udupi.Badge.make(~children="Info", ~variant=Udupi.Badge.Info),
]

let shapeBadges = [
  Udupi.Badge.make(~children="Solid", ~shape=Udupi.Shape.Solid),
  Udupi.Badge.make(~children="Soft", ~shape=Udupi.Shape.Soft),
  Udupi.Badge.make(~children="Outline", ~shape=Udupi.Shape.Outline),
  Udupi.Badge.make(~children="Text", ~shape=Udupi.Shape.Text),
]

let sizeBadges = [
  Udupi.Badge.make(~children="Default", ~size=Udupi.Size.Default),
  Udupi.Badge.make(~children="Small", ~size=Udupi.Size.Small),
  Udupi.Badge.make(~children="Medium", ~size=Udupi.Size.Medium),
  Udupi.Badge.make(~children="Large", ~size=Udupi.Size.Large),
]

let radiusBadges = [
  Udupi.Badge.make(~children="Default", ~radius=Udupi.Badge.Default),
  Udupi.Badge.make(~children="Pilled", ~radius=Udupi.Badge.Pilled),
  Udupi.Badge.make(~children="None", ~radius=Udupi.Badge.NoRadius),
]

let stateBadges = [
  Udupi.Badge.make(
    ~children="New",
    ~variant=Udupi.Badge.Success,
    ~shape=Udupi.Shape.Soft,
    ~icon=dotIconSvg,
  ),
  Udupi.Badge.make(~children="Removable", ~variant=Udupi.Badge.Info, ~dismissible=true),
  Udupi.Badge.make(
    ~children="Disabled",
    ~variant=Udupi.Badge.Secondary,
    ~dismissible=true,
    ~disabled=true,
  ),
]

let renderAll = badges => badges->Array.map(renderBadge)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("variants", renderAll(variantBadges))
render("shapes", renderAll(shapeBadges))
render("sizes", renderAll(sizeBadges))
render("radii", renderAll(radiusBadges))
render("states", renderAll(stateBadges))
