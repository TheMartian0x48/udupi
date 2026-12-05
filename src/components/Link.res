type variant =
  | Primary
  | Secondary
  | Danger

let variantToClass = variant =>
  switch variant {
  | Primary => "link--primary"
  | Secondary => "link--secondary"
  | Danger => "link--danger"
  }

let shapeToClass = shape => `link--${Tokens.Shape.toString(shape)}`

let radiusToClass = radius =>
  switch radius {
  | Tokens.Radius.Default => "link--radius-default"
  | Tokens.Radius.Round | Tokens.Radius.Pill => `link--${Tokens.Radius.toString(radius)}`
  | Tokens.Radius.None => "link--radius-none"
  }

let sizeToClass = size =>
  switch size {
  | Tokens.Size.Default => ""
  | Tokens.Size.Small | Tokens.Size.Medium | Tokens.Size.Large =>
    `link--${Tokens.Size.toString(size)}`
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  variant: variant,
  size: Tokens.Size.t,
  radius: Tokens.Radius.t,
  shape: Tokens.Shape.t,
  disabled: bool,
  href?: string,
  target?: string,
  rel?: string,
  ariaLabel?: string,
  children: string,
}

let make = (
  ~children,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~variant=Primary,
  ~size=Tokens.Size.Default,
  ~radius=Tokens.Radius.Default,
  ~shape=Tokens.Shape.Solid,
  ~disabled=false,
  ~href=?,
  ~target=?,
  ~rel=?,
  ~ariaLabel=?,
): props => {
  ?id,
  ?className,
  attributes,
  variant,
  size,
  radius,
  shape,
  disabled,
  ?href,
  ?target,
  ?rel,
  ?ariaLabel,
  children,
}

// Browsers add rel="noopener noreferrer" implicitly for target="_blank" only
// in modern versions; set it explicitly so behavior doesn't depend on that.
let linkRel = (props: props): string =>
  switch props.rel {
  | Some(value) => value
  | None =>
    switch props.target {
    | Some("_blank") => "noopener noreferrer"
    | _ => ""
    }
  }

let linkClass = (props: props): string => {
  let classes = [
    "link",
    variantToClass(props.variant),
    shapeToClass(props.shape),
    radiusToClass(props.radius),
    sizeToClass(props.size),
  ]
  let classes = props.disabled ? Array.concat(classes, ["link--disabled"]) : classes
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
  let href = switch props.href {
  | Some(value) => Core.escapeAttribute(value)
  | None => ""
  }
  let targetAttr = switch props.target {
  | Some(value) => ` target="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let rel = linkRel(props)
  let relAttr = rel == "" ? "" : ` rel="${Core.escapeAttribute(rel)}"`
  let disabledAttr = props.disabled ? ` aria-disabled="true" tabindex="-1"` : ""
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<a href="${href}"${id}${targetAttr}${relAttr} class="${Core.escapeAttribute(
      linkClass(props),
    )}"${disabledAttr}${ariaLabelAttr}${attributes}>${props.children}</a>`
}
