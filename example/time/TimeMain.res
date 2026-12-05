type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

module Stimulus = {
  type application
  @module("@hotwired/stimulus") @scope("Application") external start: unit => application = "start"
  @send external register: (application, string, 'controller) => unit = "register"
}

@module("../../src/controllers/TimeController.mjs")
external timeController: 'controller = "default"

let application = Stimulus.start()
application->Stimulus.register("udupi-time", timeController)

let renderTime = props => Udupi.Time.render(props)

let now = Date.fromString("2026-03-05T14:30:00.000Z")

let heroTimes = [Udupi.Time.make(~value=now, ~format=Udupi.Time.Human)]

let formatTimes = [
  Udupi.Time.make(~value=now, ~format=Udupi.Time.Iso),
  Udupi.Time.make(~value=now, ~format=Udupi.Time.IsoTime),
  Udupi.Time.make(~value=now, ~format=Udupi.Time.Human),
  Udupi.Time.make(~value=now, ~format=Udupi.Time.HumanTime),
]

let unformattedTimes = [Udupi.Time.make(~value=now)]

let renderAll = times => times->Array.map(renderTime)->Array.join(" · ")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-time", renderAll(heroTimes))
render("formats", renderAll(formatTimes))
render("unformatted", renderAll(unformattedTimes))
