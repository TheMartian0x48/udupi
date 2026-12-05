type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  email?: string,
  ariaLabel?: string,
  children: string,
}

let make = (
  ~children,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~email=?,
  ~ariaLabel=?,
): props => {
  ?id,
  ?className,
  attributes,
  ?email,
  ?ariaLabel,
  children,
}

let mailClass = (props: props): string => {
  let classes = ["mail"]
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
  let email = switch props.email {
  | Some(value) => Core.escapeAttribute(value)
  | None => ""
  }
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<a${id} href="mailto:${email}" class="${Core.escapeAttribute(
      mailClass(props),
    )}"${ariaLabelAttr}${attributes}>${props.children}</a>`
}
