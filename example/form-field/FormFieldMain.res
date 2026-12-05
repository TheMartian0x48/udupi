type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let heroField = Udupi.FormField.render(
  Udupi.FormField.make(
    ~label="Email address",
    ~labelFor="hero-email",
    ~required=true,
    ~help="We'll never share your email.",
  ),
  Udupi.Input.render(Udupi.Input.make(~id="hero-email", ~type_=Udupi.Input.Email, ~required=true)),
)

let errorField = Udupi.FormField.render(
  Udupi.FormField.make(
    ~label="Password",
    ~labelFor="password",
    ~required=true,
    ~error="Password must be at least 8 characters.",
  ),
  Udupi.Input.render(
    Udupi.Input.make(~id="password", ~type_=Udupi.Input.Password, ~required=true, ~error=true),
  ),
)

let plainField = Udupi.FormField.render(
  Udupi.FormField.make(~label="Name", ~labelFor="name"),
  Udupi.Input.render(Udupi.Input.make(~id="name", ~placeholder="Jane Doe")),
)

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-form-field", heroField)
render("states", plainField ++ errorField)
