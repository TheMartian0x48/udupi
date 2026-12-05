type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

module Stimulus = {
  type application
  @module("@hotwired/stimulus") @scope("Application") external start: unit => application = "start"
  @send external register: (application, string, 'controller) => unit = "register"
}

@module("../../src/controllers/DropdownController.mjs")
external dropdownController: 'controller = "default"

let application = Stimulus.start()
application->Stimulus.register("udupi-dropdown", dropdownController)

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let pencilIcon = Icon.render(Icon.make(~name="pencil-simple"))
let copyIcon = Icon.render(Icon.make(~name="copy"))
let trashIcon = Icon.render(Icon.make(~name="trash"))

let heroDropdown = Udupi.Dropdown.render(
  Udupi.Dropdown.make(~id="hero-dropdown", ~label="Actions"),
  Udupi.Dropdown.Item.render(Udupi.Dropdown.Item.make(~label="Edit", ~icon=pencilIcon)) ++
  Udupi.Dropdown.Item.render(Udupi.Dropdown.Item.make(~label="Duplicate", ~icon=copyIcon)) ++
  Udupi.Dropdown.Divider.render(Udupi.Dropdown.Divider.make()) ++
  Udupi.Dropdown.Item.render(
    Udupi.Dropdown.Item.make(~label="Delete", ~icon=trashIcon, ~danger=true),
  ),
)

let labeledDropdown = Udupi.Dropdown.render(
  Udupi.Dropdown.make(~id="labeled-dropdown", ~label="Account"),
  Udupi.Dropdown.Label.render(Udupi.Dropdown.Label.make(), "Signed in as jane@example.com") ++
  Udupi.Dropdown.Divider.render(Udupi.Dropdown.Divider.make()) ++
  Udupi.Dropdown.Item.render(Udupi.Dropdown.Item.make(~label="Settings", ~href="#api")) ++
  Udupi.Dropdown.Item.render(Udupi.Dropdown.Item.make(~label="Sign out")),
)

let rightDropdown = Udupi.Dropdown.render(
  Udupi.Dropdown.make(~id="right-dropdown", ~label="Options", ~right=true),
  Udupi.Dropdown.Item.render(Udupi.Dropdown.Item.make(~label="Export")) ++
  Udupi.Dropdown.Item.render(Udupi.Dropdown.Item.make(~label="Archive")),
)

let radiusNoneDropdown = Udupi.Dropdown.render(
  Udupi.Dropdown.make(~id="radius-none-dropdown", ~label="More", ~radius=Udupi.Dropdown.NoRadius),
  Udupi.Dropdown.Item.render(Udupi.Dropdown.Item.make(~label="Share")) ++
  Udupi.Dropdown.Item.render(Udupi.Dropdown.Item.make(~label="Report")),
)

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-dropdown", heroDropdown)
render("states", labeledDropdown ++ rightDropdown ++ radiusNoneDropdown)
