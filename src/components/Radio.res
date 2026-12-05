type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  name?: string,
  value?: string,
  label?: string,
  checked: bool,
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
  ~name=?,
  ~value=?,
  ~label=?,
  ~checked=false,
  ~disabled=false,
  ~required=false,
  ~error=false,
  ~ariaLabel=?,
  ~ariaDescribedBy=?,
): props => {
  ?id,
  ?className,
  attributes,
  ?name,
  ?value,
  ?label,
  checked,
  disabled,
  required,
  error,
  ?ariaLabel,
  ?ariaDescribedBy,
}

let radioClass = (props: props): string => {
  let classes = [
    "radio",
    props.disabled ? "radio--disabled" : "",
    props.error ? "radio--error" : "",
  ]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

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
  let labelHtml = switch props.label {
  | Some(value) => `<span class="radio__label">${Core.escapeAttribute(value)}</span>`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<label class="${Core.escapeAttribute(
      radioClass(props),
    )}"><input type="radio" class="radio__input"${id}${nameAttr}${valueAttr}${checkedAttr}${disabledAttr}${requiredAttr}${invalidAttr}${ariaLabelAttr}${ariaDescribedByAttr}${attributes} /><div class="radio__control"><span class="radio__circle"></span></div>${labelHtml}</label>`
}
