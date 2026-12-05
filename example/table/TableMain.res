type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let th = label => `<th scope="col">${label}</th>`
let td = value => `<td>${value}</td>`

let header = Udupi.Table.Header.render(
  Udupi.Table.Header.make(),
  th("Name") ++ th("Role") ++ th("Status"),
)

let row = (name, role, status) =>
  Udupi.Table.Row.render(Udupi.Table.Row.make(), td(name) ++ td(role) ++ td(status))

let rows = [
  row("Ada Lovelace", "Engineer", "Active"),
  row("Grace Hopper", "Engineer", "Active"),
  row("Alan Turing", "Researcher", "Invited"),
  row("Margaret Hamilton", "Engineer", "Active"),
]

let body = Udupi.Table.Body.render(Udupi.Table.Body.make(), rows->Array.join(""))

let heroTable = Udupi.Table.render(
  Udupi.Table.make(~header, ~striped=true, ~hover=true, ~ariaLabel="Team members"),
  body,
)

let compactTable = Udupi.Table.render(
  Udupi.Table.make(~header, ~compact=true, ~ariaLabel="Team members, compact"),
  body,
)

let stickyTable = Udupi.Table.render(
  Udupi.Table.make(
    ~header,
    ~stickyHeader=true,
    ~maxHeight="12rem",
    ~caption="Scroll to see the sticky header in action.",
    ~ariaLabel="Team members, scrollable",
  ),
  body,
)

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-table", heroTable)
render("compact", compactTable)
render("sticky", stickyTable)
