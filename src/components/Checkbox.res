// Local two-value radius, same convention as Alert/Tooltip/ListGroup —
// Tokens.Radius's Round/Pill don't make sense for a small square control.
type radius =
  | Default
  | NoRadius

let radiusToClass = radius =>
  switch radius {
  | Default => ""
  | NoRadius => "checkbox--radius-none"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  name?: string,
  value?: string,
  label?: string,
  checked: bool,
  indeterminate: bool,
  disabled: bool,
  required: bool,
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
  ~label=?,
  ~checked=false,
  ~indeterminate=false,
  ~disabled=false,
  ~required=false,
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
  ?label,
  checked,
  indeterminate,
  disabled,
  required,
  error,
  ?ariaLabel,
  ?ariaDescribedBy,
}

let checkboxClass = (props: props): string => {
  let classes = [
    "checkbox",
    radiusToClass(props.radius),
    props.disabled ? "checkbox--disabled" : "",
    props.error ? "checkbox--error" : "",
    props.indeterminate ? "checkbox--indeterminate" : "",
  ]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// `indeterminate` is visual-only here — the native `.indeterminate`
// property must still be set from JS, since there's no HTML attribute for
// it. data-indeterminate is just a CSS hook for the custom control below.
let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let nameAttr = switch props.name {
  | Some(value) => ` name="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let valueAttr = switch props.value {
  | Some(value) => ` value="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let checkedAttr = props.checked ? " checked" : ""
  let disabledAttr = props.disabled ? " disabled" : ""
  let requiredAttr = props.required ? " required" : ""
  let invalidAttr = props.error ? ` aria-invalid="true"` : ""
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaDescribedByAttr = switch props.ariaDescribedBy {
  | Some(value) => ` aria-describedby="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let indeterminateAttr = props.indeterminate ? ` data-indeterminate="true"` : ""
  let labelHtml = switch props.label {
  | Some(value) => `<span class="checkbox__label">${Core.escapeAttribute(value)}</span>`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)
  // Indeterminate is a fixed snapshot at render time (see the caveat
  // above), so only the relevant icon is ever emitted — `checked` is the
  // one state that can change live via user interaction after render
  // without a re-render, so that icon stays in the DOM and :checked in CSS
  // decides its visibility.
  let icon = props.indeterminate
    ? Icon.render(
        Icon.make(
          ~name="minus",
          ~weight=Icon.Weight.Bold,
          ~className="checkbox__icon checkbox__icon--indeterminate",
        ),
      )
    : Icon.render(
        Icon.make(
          ~name="check",
          ~weight=Icon.Weight.Bold,
          ~className="checkbox__icon checkbox__icon--check",
        ),
      )

  `<label class="${Core.escapeAttribute(
      checkboxClass(props),
    )}"><input type="checkbox" class="checkbox__input"${id}${nameAttr}${valueAttr}${checkedAttr}${disabledAttr}${requiredAttr}${invalidAttr}${ariaLabelAttr}${ariaDescribedByAttr}${indeterminateAttr}${attributes} /><div class="checkbox__control">${icon}</div>${labelHtml}</label>`
}
