type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let renderMail = props => Udupi.Mail.render(props)

let heroMails = [Udupi.Mail.make(~children="hello@udupi.dev", ~email="hello@udupi.dev")]

let basicMails = [
  Udupi.Mail.make(~children="Contact support", ~email="support@udupi.dev"),
  Udupi.Mail.make(~children="Email us", ~email="team@udupi.dev", ~ariaLabel="Email the Udupi team"),
  Udupi.Mail.make(~children="Custom styled", ~email="hello@udupi.dev", ~className="link"),
]

let renderAll = mails => mails->Array.map(renderMail)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-mail", renderAll(heroMails))
render("basic", renderAll(basicMails))
