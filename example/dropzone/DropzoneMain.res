type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

module Stimulus = {
  type application
  @module("@hotwired/stimulus") @scope("Application") external start: unit => application = "start"
  @send external register: (application, string, 'controller) => unit = "register"
}

@module("../../src/controllers/DropzoneController.mjs")
external dropzoneController: 'controller = "default"

let application = Stimulus.start()
application->Stimulus.register("udupi-dropzone", dropzoneController)

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let heroDropzone = Udupi.Dropzone.render(Udupi.Dropzone.make(~id="hero-dropzone", ~multiple=true))

let stateDropzones = [
  Udupi.Dropzone.render(
    Udupi.Dropzone.make(
      ~id="dz-label",
      ~label="Upload resume",
      ~helpText="PDF up to 10MB.",
      ~accept=".pdf",
    ),
  ),
  Udupi.Dropzone.render(
    Udupi.Dropzone.make(~id="dz-error", ~helpText="Only image files are accepted.", ~error=true),
  ),
  Udupi.Dropzone.render(Udupi.Dropzone.make(~id="dz-disabled", ~disabled=true)),
  Udupi.Dropzone.render(Udupi.Dropzone.make(~id="dz-radius-none", ~radius=Udupi.Dropzone.NoRadius)),
  Udupi.Dropzone.render(
    Udupi.Dropzone.make(
      ~id="dz-multiple",
      ~label="Upload multiple files",
      ~helpText="Drop, paste, or select more than one file at once.",
      ~multiple=true,
    ),
  ),
]

let sourceLink = Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)

render("source-link", Udupi.Link.render(sourceLink))
render("hero-dropzone", heroDropzone)
render("states", stateDropzones->Array.join(""))
