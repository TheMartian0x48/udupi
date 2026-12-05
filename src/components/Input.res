type radius =
  | Default
  | NoRadius

type type_ =
  | Text
  | Email
  | Tel
  | Number
  | Password
  | Url
  | Search
  | Date
  | DatetimeLocal

let typeToString = type_ =>
  switch type_ {
  | Text => "text"
  | Email => "email"
  | Tel => "tel"
  | Number => "number"
  | Password => "password"
  | Url => "url"
  | Search => "search"
  | Date => "date"
  | DatetimeLocal => "datetime-local"
  }

type autocomplete =
  | Off
  | On
  | Name
  | Email
  | Username
  | NewPassword
  | CurrentPassword
  | Tel
  | AddressLevel1
  | AddressLevel2
  | PostalCode
  | Country

let autocompleteToString = autocomplete =>
  switch autocomplete {
  | Off => "off"
  | On => "on"
  | Name => "name"
  | Email => "email"
  | Username => "username"
  | NewPassword => "new-password"
  | CurrentPassword => "current-password"
  | Tel => "tel"
  | AddressLevel1 => "address-level1"
  | AddressLevel2 => "address-level2"
  | PostalCode => "postal-code"
  | Country => "country"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  name?: string,
  type_: type_,
  value?: string,
  placeholder?: string,
  step?: string,
  min?: string,
  max?: string,
  maxLength?: string,
  pattern?: string,
  autocomplete: autocomplete,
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
  ~type_=Text,
  ~value=?,
  ~placeholder=?,
  ~step=?,
  ~min=?,
  ~max=?,
  ~maxLength=?,
  ~pattern=?,
  ~autocomplete=On,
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
  type_,
  ?value,
  ?placeholder,
  ?step,
  ?min,
  ?max,
  ?maxLength,
  ?pattern,
  autocomplete,
  required,
  disabled,
  error,
  ?ariaLabel,
  ?ariaDescribedBy,
}

let inputClass = (props: props): string => {
  let classes = ["input"]
  let classes = switch props.radius {
  | Default => classes
  | NoRadius => Array.concat(classes, ["input--radius-none"])
  }
  let classes = props.error ? Array.concat(classes, ["input--error"]) : classes
  let classes = props.disabled ? Array.concat(classes, ["input--disabled"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Renders a versatile, themeable HTML input element with full accessibility coverage.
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
  let placeholderAttr = switch props.placeholder {
  | Some(value) => ` placeholder="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let stepAttr = switch props.step {
  | Some(value) => ` step="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let minAttr = switch props.min {
  | Some(value) => ` min="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let maxAttr = switch props.max {
  | Some(value) => ` max="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let maxLengthAttr = switch props.maxLength {
  | Some(value) => ` maxlength="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let patternAttr = switch props.pattern {
  | Some(value) => ` pattern="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let requiredAttr = props.required ? " required" : ""
  let disabledAttr = props.disabled ? " disabled" : ""
  let ariaInvalidAttr = props.error ? ` aria-invalid="true"` : ""
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaDescribedByAttr = switch props.ariaDescribedBy {
  | Some(value) => ` aria-describedby="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<input${id}${nameAttr} type="${typeToString(
      props.type_,
    )}"${valueAttr}${placeholderAttr}${stepAttr}${minAttr}${maxAttr}${maxLengthAttr}${patternAttr} autocomplete="${autocompleteToString(
      props.autocomplete,
    )}" class="${Core.escapeAttribute(
      inputClass(props),
    )}"${requiredAttr}${disabledAttr}${ariaInvalidAttr}${ariaLabelAttr}${ariaDescribedByAttr}${attributes}/>`
}
