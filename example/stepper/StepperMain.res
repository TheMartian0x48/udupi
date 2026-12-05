type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderStepper = props => Udupi.Stepper.render(props)

let heroStepper = Udupi.Stepper.make(
  ~steps=[
    Udupi.Stepper.makeItem(~title="Account", ~state=Udupi.Stepper.Completed),
    Udupi.Stepper.makeItem(~title="Shipping", ~state=Udupi.Stepper.Active),
    Udupi.Stepper.makeItem(~title="Payment", ~state=Udupi.Stepper.Inactive),
    Udupi.Stepper.makeItem(~title="Review", ~state=Udupi.Stepper.Inactive),
  ],
)

let verticalStepper = Udupi.Stepper.make(
  ~vertical=true,
  ~steps=[
    Udupi.Stepper.makeItem(
      ~title="Create account",
      ~description="Choose a username and password.",
      ~state=Udupi.Stepper.Completed,
    ),
    Udupi.Stepper.makeItem(
      ~title="Verify email",
      ~description="Check your inbox for a confirmation link.",
      ~state=Udupi.Stepper.Active,
    ),
    Udupi.Stepper.makeItem(
      ~title="Set up profile",
      ~description="Add a photo and bio.",
      ~state=Udupi.Stepper.Inactive,
    ),
  ],
)

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-stepper", renderStepper(heroStepper))
render("vertical", renderStepper(verticalStepper))
