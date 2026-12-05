type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let footer = (dialogId, confirmLabel) =>
  Udupi.Dialog.Footer.render(
    Udupi.Dialog.Footer.make(),
    Udupi.Button.render(
      Udupi.Button.make(
        ~children="Cancel",
        ~variant=Udupi.Button.Secondary,
        ~shape=Udupi.Shape.Outline,
        ~attributes=Dict.fromArray([("onclick", `document.getElementById('${dialogId}').close()`)]),
      ),
    ) ++
    Udupi.Button.render(
      Udupi.Button.make(
        ~children=confirmLabel,
        ~attributes=Dict.fromArray([("onclick", `document.getElementById('${dialogId}').close()`)]),
      ),
    ),
  )

let basicDialog = Udupi.Dialog.render(
  Udupi.Dialog.make(
    ~id="basic-dialog",
    ~title="Delete item",
    ~description="This action cannot be undone.",
  ),
  "<p>Are you sure you want to delete this item?</p>" ++ footer("basic-dialog", "Delete"),
)

// Labeled by the dialog's actual rendered size (see Dialog.res's sizeToClass
// comment: Tokens.Size.Default->"md", Small->"sm", Medium->"lg",
// Large->"xl") rather than by the Tokens.Size constructor name, so the demo
// isn't misleading about what each button opens.
let sizeDialogs = [
  (Udupi.Size.Small, "sm"),
  (Udupi.Size.Default, "md"),
  (Udupi.Size.Medium, "lg"),
  (Udupi.Size.Large, "xl"),
]

let sizeDialog = (size, label) => {
  let id = `dialog-${label}`
  Udupi.Dialog.render(
    Udupi.Dialog.make(~id, ~title=`Size: ${label}`, ~size),
    `<p>This dialog uses the ${label} size.</p>` ++ footer(id, "OK"),
  )
}

let openButton = (id, label) =>
  Udupi.Button.make(
    ~children=label,
    ~variant=Udupi.Button.Secondary,
    ~shape=Udupi.Shape.Outline,
    ~attributes=Dict.fromArray([("onclick", `document.getElementById('${id}').showModal()`)]),
  )

render(
  "source-link",
  Udupi.Link.render(Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)),
)

render("hero-dialog", Udupi.Button.render(openButton("basic-dialog", "Delete item")) ++ basicDialog)

render(
  "size-dialogs",
  sizeDialogs
  ->Array.map(((size, label)) => {
    let id = `dialog-${label}`
    Udupi.Button.render(openButton(id, `Open ${label}`)) ++ sizeDialog(size, label)
  })
  ->Array.join(""),
)
