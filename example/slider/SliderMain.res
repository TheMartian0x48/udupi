type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

module Stimulus = {
  type application
  @module("@hotwired/stimulus") @scope("Application") external start: unit => application = "start"
  @send external register: (application, string, 'controller) => unit = "register"
}

@module("../../src/controllers/SliderController.mjs")
external sliderController: 'controller = "default"

let application = Stimulus.start()
application->Stimulus.register("udupi-slider", sliderController)

let renderSlider = props => Udupi.Slider.render(props)

let heroSliders = [Udupi.Slider.make(~label="Volume", ~value=40.0, ~showValue=true)]

let stateSliders = [
  Udupi.Slider.make(~label="Brightness", ~value=65.0, ~showValue=true),
  Udupi.Slider.make(~label="Zoom", ~min=1.0, ~max=5.0, ~step=0.5, ~value=2.5, ~showValue=true),
  Udupi.Slider.make(~label="Disabled", ~value=30.0, ~showValue=true, ~disabled=true),
]

let renderAll = sliders => sliders->Array.map(renderSlider)->Array.join("")

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-slider", renderAll(heroSliders))
render("states", renderAll(stateSliders))
