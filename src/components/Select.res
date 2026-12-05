type radius =
  | Default
  | NoRadius

type selectOption = {
  label: string,
  value: string,
  disabled: bool,
}

let makeOption = (~label, ~value, ~disabled=false): selectOption => {label, value, disabled}

let chevronIcon = Icon.render(Icon.make(~name="caret-down", ~weight=Icon.Weight.Bold))

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  name?: string,
  value?: string,
  placeholder?: string,
  options: array<selectOption>,
  required: bool,
  disabled: bool,
  error: bool,
  ariaLabel?: string,
  ariaDescribedBy?: string,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~radius=Default,
  ~name=?,
  ~value=?,
  ~placeholder=?,
  ~options=[],
  ~required=false,
  ~disabled=false,
  ~error=false,
  ~ariaLabel=?,
  ~ariaDescribedBy=?,
): props => {
  ?id,
  ?className,
  attributes,
  radius,
  ?name,
  ?value,
  ?placeholder,
  options,
  required,
  disabled,
  error,
  ?ariaLabel,
  ?ariaDescribedBy,
}

let selectClass = (props: props): string => {
  let classes = ["select"]
  let classes = switch props.radius {
  | Default => classes
  | NoRadius => Array.concat(classes, ["select--radius-none"])
  }
  let classes = props.error ? Array.concat(classes, ["select--error"]) : classes
  let classes = props.disabled ? Array.concat(classes, ["select--disabled"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Renders a custom-styled dropdown selection list, wrapping a native <select>.
let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let nameAttr = switch props.name {
  | Some(value) => ` name="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let requiredAttr = props.required ? " required" : ""
  let disabledAttr = props.disabled ? " disabled" : ""
  let invalidAttr = props.error ? ` aria-invalid="true"` : ""
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaDescribedByAttr = switch props.ariaDescribedBy {
  | Some(value) => ` aria-describedby="${Core.escapeAttribute(value)}"`
  | None => ""
  }

  let placeholderOption = switch props.placeholder {
  | Some(value) =>
    let selectedAttr = props.value->Option.isNone ? " selected" : ""
    `<option value="" disabled${selectedAttr}>${Core.escapeAttribute(value)}</option>`
  | None => ""
  }

  let optionsHtml =
    props.options
    ->Array.map(option => {
      let disabledOptAttr = option.disabled ? " disabled" : ""
      let selectedAttr = switch props.value {
      | Some(value) if value == option.value => " selected"
      | _ => ""
      }
      `<option value="${Core.escapeAttribute(
          option.value,
        )}"${disabledOptAttr}${selectedAttr}>${Core.escapeAttribute(option.label)}</option>`
    })
    ->Array.join("")

  let attributes = Core.serializeAttributes(props.attributes)

  `<div class="select-container"><select${id}${nameAttr} class="${Core.escapeAttribute(
      selectClass(props),
    )}"${requiredAttr}${disabledAttr}${invalidAttr}${ariaLabelAttr}${ariaDescribedByAttr}${attributes}>${placeholderOption}${optionsHtml}</select><div class="select__indicator">${chevronIcon}</div></div>`
}
