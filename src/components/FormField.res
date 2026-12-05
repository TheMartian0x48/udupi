type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  label?: string,
  labelFor?: string,
  required: bool,
  error?: string,
  help?: string,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~label=?,
  ~labelFor=?,
  ~required=false,
  ~error=?,
  ~help=?,
): props => {
  ?id,
  ?className,
  attributes,
  ?label,
  ?labelFor,
  required,
  ?error,
  ?help,
}

let formFieldClass = (props: props): string => {
  let classes = ["form-field"]
  let classes = switch props.error {
  | Some(_) => Array.concat(classes, ["form-field--error"])
  | None => classes
  }
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let warningIcon = Icon.render(Icon.make(~name="warning", ~weight=Icon.Weight.Fill))

// Renders a consistent layout for form controls, managing label association,
// error states, and help text. Wrap an Input/etc. as children.
let render = (props: props, children: string): string => {
  let fieldId = Core.uniqueId(props.id, "ff")
  let helpId = `${fieldId}-help`
  let errorId = `${fieldId}-error`

  let labelHtml = switch props.label {
  | Some(value) =>
    Label.render(
      Label.make(~className="form-field__label", ~for_=?props.labelFor, ~required=props.required),
      value,
    )
  | None => ""
  }

  let footer = switch (props.error, props.help) {
  | (Some(value), _) =>
    `<div id="${Core.escapeAttribute(
        errorId,
      )}" class="form-field__error" role="alert">${warningIcon}<span>${Core.escapeAttribute(
        value,
      )}</span></div>`
  | (None, Some(value)) =>
    `<div id="${Core.escapeAttribute(helpId)}" class="form-field__help">${Core.escapeAttribute(
        value,
      )}</div>`
  | (None, None) => ""
  }

  let attributes = Core.serializeAttributes(props.attributes)

  `<div id="${Core.escapeAttribute(fieldId)}" class="${Core.escapeAttribute(
      formFieldClass(props),
    )}"${attributes}>${labelHtml}<div class="form-field__control">${children}</div>${footer}</div>`
}
