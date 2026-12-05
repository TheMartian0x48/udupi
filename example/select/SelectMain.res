type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderSelect = props => Udupi.Select.render(props)

let fruitOptions = [
  Udupi.Select.makeOption(~label="Apple", ~value="apple"),
  Udupi.Select.makeOption(~label="Banana", ~value="banana"),
  Udupi.Select.makeOption(~label="Cherry", ~value="cherry"),
  Udupi.Select.makeOption(~label="Durian", ~value="durian", ~disabled=true),
]

let heroSelects = [Udupi.Select.make(~placeholder="Choose a fruit...", ~options=fruitOptions)]

let countryOptions = [
  Udupi.Select.makeOption(~label="United States", ~value="us"),
  Udupi.Select.makeOption(~label="United Kingdom", ~value="uk"),
  Udupi.Select.makeOption(~label="Canada", ~value="ca", ~disabled=true),
  Udupi.Select.makeOption(~label="Germany", ~value="de"),
  Udupi.Select.makeOption(~label="Japan", ~value="jp"),
]

let ariaLabelSelects = [
  Udupi.Select.make(
    ~placeholder="Choose a country…",
    ~options=countryOptions,
    ~ariaLabel="Placeholder",
  ),
]

let stateSelects = [
  Udupi.Select.make(~placeholder="Default", ~options=fruitOptions),
  Udupi.Select.make(~options=fruitOptions, ~value="banana"),
  Udupi.Select.make(~placeholder="This field has an error.", ~options=fruitOptions, ~error=true),
  Udupi.Select.make(~placeholder="This field is disabled.", ~options=fruitOptions, ~disabled=true),
  Udupi.Select.make(
    ~placeholder="Square corners",
    ~options=fruitOptions,
    ~radius=Udupi.Select.NoRadius,
  ),
]

let renderAll = selects => selects->Array.map(renderSelect)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-select", renderAll(heroSelects))
render("states", renderAll(stateSelects))
render("aria-label", renderAll(ariaLabelSelects))
