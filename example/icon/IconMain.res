type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderIcon = props => Udupi.Icon.render(props)

let weightIcons = [
  Udupi.Icon.make(~name="heart", ~weight=Udupi.Icon.Weight.Thin),
  Udupi.Icon.make(~name="heart", ~weight=Udupi.Icon.Weight.Light),
  Udupi.Icon.make(~name="heart", ~weight=Udupi.Icon.Weight.Regular),
  Udupi.Icon.make(~name="heart", ~weight=Udupi.Icon.Weight.Bold),
  Udupi.Icon.make(~name="heart", ~weight=Udupi.Icon.Weight.Fill),
  Udupi.Icon.make(~name="heart", ~weight=Udupi.Icon.Weight.Duotone),
]

let nameIcons = [
  Udupi.Icon.make(~name="house", ~weight=Udupi.Icon.Weight.Duotone),
  Udupi.Icon.make(~name="magnifying-glass", ~weight=Udupi.Icon.Weight.Duotone),
  Udupi.Icon.make(~name="bell", ~weight=Udupi.Icon.Weight.Duotone),
  Udupi.Icon.make(~name="gear", ~weight=Udupi.Icon.Weight.Duotone),
  Udupi.Icon.make(~name="user-circle", ~weight=Udupi.Icon.Weight.Duotone),
  Udupi.Icon.make(~name="shopping-cart", ~weight=Udupi.Icon.Weight.Duotone),
]

let stateIcons = [
  Udupi.Icon.make(~name="sun", ~weight=Udupi.Icon.Weight.Fill, ~ariaLabel="Sunny"),
  Udupi.Icon.make(~name="cloud", ~weight=Udupi.Icon.Weight.Fill, ~ariaLabel="Cloudy"),
]

let renderAll = icons => icons->Array.map(renderIcon)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("weights", renderAll(weightIcons))
render("names", renderAll(nameIcons))
render("states", renderAll(stateIcons))
