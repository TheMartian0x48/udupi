type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

module Stimulus = {
  type application
  @module("@hotwired/stimulus") @scope("Application") external start: unit => application = "start"
  @send external register: (application, string, 'controller) => unit = "register"
}

@module("../../src/controllers/AutocompleteController.mjs")
external autocompleteController: 'controller = "default"

let application = Stimulus.start()
application->Stimulus.register("udupi-autocomplete", autocompleteController)

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

let renderAutocomplete = props => Udupi.Autocomplete.render(props)

let fruitOptions = [
  Udupi.Autocomplete.makeOption(~value="apple", ~label="Apple"),
  Udupi.Autocomplete.makeOption(~value="apricot", ~label="Apricot"),
  Udupi.Autocomplete.makeOption(~value="banana", ~label="Banana"),
  Udupi.Autocomplete.makeOption(~value="blueberry", ~label="Blueberry"),
  Udupi.Autocomplete.makeOption(~value="cherry", ~label="Cherry"),
  Udupi.Autocomplete.makeOption(~value="grape", ~label="Grape"),
  Udupi.Autocomplete.makeOption(~value="mango", ~label="Mango"),
  Udupi.Autocomplete.makeOption(~value="orange", ~label="Orange"),
]

let heroAutocomplete = Udupi.Autocomplete.make(
  ~placeholder="Search fruit…",
  ~label="Fruit",
  ~options=fruitOptions,
)

let stateAutocompletes = [
  Udupi.Autocomplete.make(~placeholder="Empty", ~label="Empty", ~options=fruitOptions),
  Udupi.Autocomplete.make(
    ~placeholder="With value",
    ~label="With value",
    ~value="Mango",
    ~options=fruitOptions,
  ),
  Udupi.Autocomplete.make(
    ~placeholder="Disabled",
    ~label="Disabled",
    ~disabled=true,
    ~options=fruitOptions,
  ),
  Udupi.Autocomplete.make(
    ~placeholder="Required field",
    ~label="Required field",
    ~error=true,
    ~required=true,
    ~options=fruitOptions,
  ),
]

let radiusAutocompletes = [
  Udupi.Autocomplete.make(
    ~placeholder="Default radius",
    ~label="Default radius",
    ~options=fruitOptions,
  ),
  Udupi.Autocomplete.make(
    ~placeholder="No radius",
    ~label="No radius",
    ~radius=Udupi.Autocomplete.NoRadius,
    ~options=fruitOptions,
  ),
]

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

render("source-link", Udupi.Link.render(sourceLink))
render("hero-autocomplete", renderAutocomplete(heroAutocomplete))
render("states", stateAutocompletes->Array.map(renderAutocomplete)->Array.join(""))
render("radii", radiusAutocompletes->Array.map(renderAutocomplete)->Array.join(""))
