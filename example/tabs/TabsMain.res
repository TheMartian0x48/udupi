type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

module Stimulus = {
  type application
  @module("@hotwired/stimulus") @scope("Application") external start: unit => application = "start"
  @send external register: (application, string, 'controller) => unit = "register"
}

@module("../../src/controllers/TabsController.mjs")
external tabsController: 'controller = "default"

let application = Stimulus.start()
application->Stimulus.register("udupi-tabs", tabsController)

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let activeValue = "profile"

let trigger = (value, label) =>
  Udupi.Tabs.Trigger.render(Udupi.Tabs.Trigger.make(~value, ~activeValue), label)

let content = (value, body) =>
  Udupi.Tabs.Content.render(Udupi.Tabs.Content.make(~value, ~activeValue), body)

let tabsList = Udupi.Tabs.List.render(
  Udupi.Tabs.List.make(),
  trigger("profile", "Profile") ++
  trigger("account", "Account") ++
  trigger("notifications", "Notifications") ++
  Udupi.Tabs.Trigger.render(
    Udupi.Tabs.Trigger.make(~value="billing", ~activeValue, ~disabled=true),
    "Billing",
  ),
)

let tabsContent =
  content("profile", "<p>Update your name, bio, and avatar.</p>") ++
  content("account", "<p>Manage your email and password.</p>") ++
  content("notifications", "<p>Choose what you get notified about.</p>") ++
  content("billing", "<p>Billing is disabled on this account.</p>")

let heroTabs = Udupi.Tabs.render(
  Udupi.Tabs.make(~defaultValue=activeValue),
  tabsList ++ tabsContent,
)

render(
  "source-link",
  Udupi.Link.render(Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)),
)
render("hero-tabs", heroTabs)
