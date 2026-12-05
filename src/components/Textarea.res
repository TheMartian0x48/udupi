type radius =
  | Default
  | NoRadius

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  name?: string,
  value?: string,
  placeholder?: string,
  rows?: int,
  maxLength?: int,
  required: bool,
  disabled: bool,
  error: bool,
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
  ~rows=?,
  ~maxLength=?,
  ~required=false,
  ~disabled=false,
  ~error=false,
  ~ariaDescribedBy=?,
): props => {
  ?id,
  ?className,
  attributes,
  radius,
  ?name,
  ?value,
  ?placeholder,
  ?rows,
  ?maxLength,
  required,
  disabled,
  error,
  ?ariaDescribedBy,
}

let textareaClass = (props: props): string => {
  let classes = ["textarea"]
  let classes = switch props.radius {
  | Default => classes
  | NoRadius => Array.concat(classes, ["textarea--radius-none"])
  }
  let classes = props.error ? Array.concat(classes, ["textarea--error"]) : classes
  let classes = props.disabled ? Array.concat(classes, ["textarea--disabled"]) : classes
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
  let placeholderAttr = switch props.placeholder {
  | Some(value) => ` placeholder="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let rowsAttr = switch props.rows {
  | Some(value) if value > 0 => ` rows="${Int.toString(value)}"`
  | _ => ""
  }
  let maxLengthAttr = switch props.maxLength {
  | Some(value) if value > 0 => ` maxlength="${Int.toString(value)}"`
  | _ => ""
  }
  let requiredAttr = props.required ? " required" : ""
  let disabledAttr = props.disabled ? " disabled" : ""
  let invalidAttr = props.error ? ` aria-invalid="true"` : ""
  let ariaDescribedByAttr = switch props.ariaDescribedBy {
  | Some(value) => ` aria-describedby="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let value = switch props.value {
  | Some(value) => Core.escapeAttribute(value)
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<textarea${id}${nameAttr}${placeholderAttr}${rowsAttr}${maxLengthAttr} class="${Core.escapeAttribute(
      textareaClass(props),
    )}"${requiredAttr}${disabledAttr}${invalidAttr}${ariaDescribedByAttr}${attributes}>${value}</textarea>`
}
