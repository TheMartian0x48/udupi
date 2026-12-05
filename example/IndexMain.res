type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderRadio = props => Udupi.Radio.render(props)

let themeRadios = [
  Udupi.Radio.make(~name="theme", ~value="light", ~label="Light"),
  Udupi.Radio.make(~name="theme", ~value="dark", ~label="Dark"),
  Udupi.Radio.make(~name="theme", ~value="gruvbox", ~label="Gruvbox"),
  Udupi.Radio.make(~name="theme", ~value="nord", ~label="Nord"),
  Udupi.Radio.make(~name="theme", ~value="solarized-light", ~label="Solarized Light"),
  Udupi.Radio.make(~name="theme", ~value="solarized-dark", ~label="Solarized Dark"),
  Udupi.Radio.make(~name="theme", ~value="ayu", ~label="Ayu"),
  Udupi.Radio.make(~name="theme", ~value="system", ~label="System", ~checked=true),
]

let renderAll = radios => radios->Array.map(renderRadio)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

render("theme-switcher", renderAll(themeRadios))
