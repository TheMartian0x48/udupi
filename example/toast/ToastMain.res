type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

module Stimulus = {
  type application
  @module("@hotwired/stimulus") @scope("Application") external start: unit => application = "start"
  @send external register: (application, string, 'controller) => unit = "register"
}

@module("../../src/controllers/ToastController.mjs")
external toastController: 'controller = "default"

let application = Stimulus.start()
application->Stimulus.register("udupi-toast", toastController)

let renderToast = props => Udupi.Toast.render(props)

let heroToasts = [
  Udupi.Toast.make(
    ~type_=Udupi.Toast.Type.Success,
    ~title="Saved",
    ~message="Your changes have been saved.",
  ),
]

let typeToasts = [
  Udupi.Toast.make(
    ~type_=Udupi.Toast.Type.Info,
    ~title="Info",
    ~message="A new version of this page is available.",
  ),
  Udupi.Toast.make(
    ~type_=Udupi.Toast.Type.Success,
    ~title="Success",
    ~message="Your changes have been saved.",
  ),
  Udupi.Toast.make(
    ~type_=Udupi.Toast.Type.Warning,
    ~title="Warning",
    ~message="Your subscription expires in 3 days.",
  ),
  Udupi.Toast.make(
    ~type_=Udupi.Toast.Type.Error,
    ~title="Error",
    ~message="Something went wrong. Please try again.",
  ),
]

// Each trigger calls window.showToast (exposed once the "udupi-toast" host
// below connects) via a plain onclick attribute, the same way the static
// Toast's own close button wires itself up without a controller.
let triggerButton = (label, message, type_) =>
  Udupi.Button.make(
    ~children=label,
    ~variant=Udupi.Button.Secondary,
    ~shape=Udupi.Shape.Outline,
    ~attributes=Dict.fromArray([("onclick", `window.showToast("${message}", "${type_}")`)]),
  )

let triggerButtons = [
  triggerButton("Show info", "A new version of this page is available.", "info"),
  triggerButton("Show success", "Your changes have been saved.", "success"),
  triggerButton("Show warning", "Your subscription expires in 3 days.", "warning"),
  triggerButton("Show error", "Something went wrong. Please try again.", "error"),
]

let renderAll = toasts => toasts->Array.map(renderToast)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-toast", renderAll(heroToasts))
render("types", renderAll(typeToasts))
render("triggers", triggerButtons->Array.map(props => Udupi.Button.render(props))->Array.join(""))
render(
  "toast-host",
  Udupi.Toast.Container.render(
    Udupi.Toast.Container.make(~position=Udupi.Toast.Position.BottomRight),
  ),
)
