type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

let renderAccordion = prop => Udupi.Accordion.render(prop)

let heroItems = [
  Udupi.Accordion.makeItem(
    ~title="What is Udupi?",
    ~content="A small ReScript library that renders framework-independent HTML strings from typed props.",
    ~isOpen=true,
  ),
  Udupi.Accordion.makeItem(
    ~title="Does it need a framework?",
    ~content="No — every component is a plain string of HTML, usable anywhere.",
  ),
  Udupi.Accordion.makeItem(
    ~title="Is it accessible?",
    ~content="Accordion uses the native <details>/<summary> elements, so keyboard and screen reader support comes for free.",
  ),
]

let heroAccordion = Udupi.Accordion.make(~items=heroItems)

let variantAccordions = [
  Udupi.Accordion.make(
    ~variant=Udupi.Accordion.Basic,
    ~items=[
      Udupi.Accordion.makeItem(~title="Basic item one", ~content="Each item is its own surface."),
      Udupi.Accordion.makeItem(~title="Basic item two", ~content="Rounded corners, spaced apart."),
    ],
  ),
  Udupi.Accordion.make(
    ~variant=Udupi.Accordion.Border,
    ~items=[
      Udupi.Accordion.makeItem(
        ~title="Bordered item one",
        ~content="Items share one outer border.",
      ),
      Udupi.Accordion.makeItem(
        ~title="Bordered item two",
        ~content="Separated by dividers, not gaps.",
      ),
    ],
  ),
  Udupi.Accordion.make(
    ~variant=Udupi.Accordion.Flush,
    ~items=[
      Udupi.Accordion.makeItem(~title="Flush item one", ~content="No border or background at all."),
      Udupi.Accordion.makeItem(~title="Flush item two", ~content="Just dividers between items."),
    ],
  ),
]

let radiusAccordions = [
  Udupi.Accordion.make(
    ~radius=Udupi.Radius.Default,
    ~items=[
      Udupi.Accordion.makeItem(~title="Default radius", ~content="Uses the shared radius token."),
    ],
  ),
  Udupi.Accordion.make(
    ~radius=Udupi.Radius.None,
    ~items=[Udupi.Accordion.makeItem(~title="No radius", ~content="Square corners.")],
  ),
]

let stateAccordion = Udupi.Accordion.make(
  ~variant=Udupi.Accordion.Border,
  ~items=[
    Udupi.Accordion.makeItem(
      ~title="Closed by default",
      ~content="isOpen defaults to false — this item starts collapsed.",
    ),
    Udupi.Accordion.makeItem(
      ~title="Open on load",
      ~content="isOpen=true renders with the `open` attribute already set.",
      ~isOpen=true,
    ),
  ],
)

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

render("source-link", Udupi.Link.render(sourceLink))
render("hero-accordion", renderAccordion(heroAccordion))
render("variants", variantAccordions->Array.map(renderAccordion)->Array.join(""))
render("radii", radiusAccordions->Array.map(renderAccordion)->Array.join(""))
render("states", renderAccordion(stateAccordion))
