type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  for_?: string,
  required: bool,
  disabled: bool,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~for_=?,
  ~required=false,
  ~disabled=false,
): props => {
  ?id,
  ?className,
  attributes,
  ?for_,
  required,
  disabled,
}

let labelClass = (props: props): string => {
  let classes = ["label"]
  let classes = props.disabled ? Array.concat(classes, ["label--disabled"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Renders a semantic form label, ensuring form controls have a clear,
// programmatically-associated name.
let render = (props: props, children: string): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let forAttr = switch props.for_ {
  | Some(value) => ` for="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let requiredSpan = props.required
    ? `<span class="label__required" aria-hidden="true">*</span>`
    : ""
  let attributes = Core.serializeAttributes(props.attributes)

  `<label${id}${forAttr} class="${Core.escapeAttribute(
      labelClass(props),
    )}"${attributes}>${children}${requiredSpan}</label>`
}
