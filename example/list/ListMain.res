type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let item = (~active=false, ~disabled=false, children) =>
  Udupi.ListGroup.renderItem(Udupi.ListGroup.makeItem(~children, ~active, ~disabled))

let heroList = Udupi.ListGroup.render(
  Udupi.ListGroup.make(
    ~children=[item("First item"), item(~active=true, "Active item"), item("Third item")],
    ~divided=true,
  ),
)

let variantLists = [
  Udupi.ListGroup.render(
    Udupi.ListGroup.make(
      ~children=[item("Plain row one"), item("Plain row two"), item("Plain row three")],
    ),
  ),
  Udupi.ListGroup.render(
    Udupi.ListGroup.make(
      ~children=[item("Bulleted row one"), item("Bulleted row two")],
      ~variant=Udupi.ListGroup.Bullet,
    ),
  ),
  Udupi.ListGroup.render(
    Udupi.ListGroup.make(
      ~children=[item("Numbered row one"), item("Numbered row two")],
      ~variant=Udupi.ListGroup.Number,
    ),
  ),
]

let stateList = Udupi.ListGroup.render(
  Udupi.ListGroup.make(
    ~children=[
      item("Available"),
      item(~active=true, "Selected"),
      item(~disabled=true, "Unavailable"),
    ],
    ~divided=true,
  ),
)

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-list", heroList)
render("variants", variantLists->Array.join(""))
render("states", stateList)
