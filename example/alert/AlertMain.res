type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

module Stimulus = {
  type application
  @module("@hotwired/stimulus") @scope("Application") external start: unit => application = "start"
  @send external register: (application, string, 'controller) => unit = "register"
}

@module("../../src/controllers/AlertController.mjs")
external alertController: 'controller = "default"

let application = Stimulus.start()
application->Stimulus.register("udupi-alert", alertController)

let renderAlert = props => Udupi.Alert.render(props)

let heroAlerts = [
  Udupi.Alert.make(
    ~children="Your changes have been saved.",
    ~variant=Udupi.Alert.Success,
    ~title="Saved",
    ~dismissible=true,
  ),
]

let variantAlerts = [
  Udupi.Alert.make(
    ~children="Your changes have been saved.",
    ~variant=Udupi.Alert.Success,
    ~title="Success",
  ),
  Udupi.Alert.make(
    ~children="Your subscription expires in 3 days.",
    ~variant=Udupi.Alert.Warning,
    ~title="Warning",
  ),
  Udupi.Alert.make(
    ~children="Something went wrong. Please try again.",
    ~variant=Udupi.Alert.Danger,
    ~title="Error",
  ),
  Udupi.Alert.make(
    ~children="A new version of this page is available.",
    ~variant=Udupi.Alert.Info,
    ~title="Info",
  ),
]

let shapeAlerts = [
  Udupi.Alert.make(~children="Solid alert", ~shape=Udupi.Shape.Solid, ~variant=Udupi.Alert.Info),
  Udupi.Alert.make(~children="Soft alert", ~shape=Udupi.Shape.Soft, ~variant=Udupi.Alert.Info),
  Udupi.Alert.make(
    ~children="Outline alert",
    ~shape=Udupi.Shape.Outline,
    ~variant=Udupi.Alert.Info,
  ),
  Udupi.Alert.make(~children="Text alert", ~shape=Udupi.Shape.Text, ~variant=Udupi.Alert.Info),
]

let stateAlerts = [
  Udupi.Alert.make(
    ~children="This message can be dismissed.",
    ~variant=Udupi.Alert.Info,
    ~dismissible=true,
  ),
  Udupi.Alert.make(
    ~children="This message has no status icon.",
    ~variant=Udupi.Alert.Success,
    ~hideIcon=true,
  ),
  Udupi.Alert.make(
    ~children="This message has square corners.",
    ~variant=Udupi.Alert.Warning,
    ~radius=Udupi.Alert.NoRadius,
  ),
  Udupi.Alert.make(
    ~children="This message dismisses itself after 5 seconds.",
    ~variant=Udupi.Alert.Success,
    ~dismissTimeout=5000,
  ),
]

let dismissButtonAlerts = [
  Udupi.Alert.make(
    ~children="This message uses the default dismiss button.",
    ~variant=Udupi.Alert.Info,
    ~dismissible=true,
    ~shape=Udupi.Shape.Outline,
  ),
  Udupi.Alert.make(
    ~children="This message uses a custom dismiss button.",
    ~variant=Udupi.Alert.Danger,
    ~dismissible=true,
    ~dismisslbeProps=Udupi.Button.make(
      ~children="Dismiss",
      ~className="alert__close",
      ~attributes=Dict.fromArray([
        ("aria-label", "Dismiss"),
        ("data-action", "udupi-alert#dismiss"),
      ]),
      ~variant=Udupi.Button.Danger,
      ~shape=Udupi.Shape.Text,
      ~size=Udupi.Size.Small,
    ),
  ),
]

let renderAll = alerts => alerts->Array.map(renderAlert)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-alert", renderAll(heroAlerts))
render("variants", renderAll(variantAlerts))
render("shapes", renderAll(shapeAlerts))
render("states", renderAll(stateAlerts))
render("dismiss-buttons", renderAll(dismissButtonAlerts))
