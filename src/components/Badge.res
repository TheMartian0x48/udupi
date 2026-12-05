type variant =
  | Primary
  | Secondary
  | Success
  | Warning
  | Danger
  | Info

let variantToClass = variant =>
  switch variant {
  | Primary => "badge--primary"
  | Secondary => "badge--secondary"
  | Success => "badge--success"
  | Warning => "badge--warning"
  | Danger => "badge--danger"
  | Info => "badge--info"
  }

let shapeToClass = shape => `badge--${Tokens.Shape.toString(shape)}`

let sizeToClass = size =>
  switch size {
  | Tokens.Size.Default => ""
  | Tokens.Size.Small | Tokens.Size.Medium | Tokens.Size.Large =>
    `badge--${Tokens.Size.toString(size)}`
  }

type radius =
  | Default
  | Pilled
  | NoRadius

let radiusToClass = radius =>
  switch radius {
  | Default => ""
  | Pilled => "badge--pilled"
  | NoRadius => "badge--radius-none"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  variant: variant,
  shape: Tokens.Shape.t,
  size: Tokens.Size.t,
  radius: radius,
  ariaLabel?: string,
  icon?: string,
  dismissible: bool,
  disabled: bool,
  children: string,
}

let make = (
  ~children,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~variant=Primary,
  ~shape=Tokens.Shape.Solid,
  ~size=Tokens.Size.Default,
  ~radius=Default,
  ~ariaLabel=?,
  ~icon=?,
  ~dismissible=false,
  ~disabled=false,
): props => {
  ?id,
  ?className,
  attributes,
  variant,
  shape,
  size,
  radius,
  ?ariaLabel,
  ?icon,
  dismissible,
  disabled,
  children,
}

let badgeClass = (props: props): string => {
  let classes = [
    "badge",
    variantToClass(props.variant),
    shapeToClass(props.shape),
    sizeToClass(props.size),
    radiusToClass(props.radius),
  ]
  let classes = props.dismissible ? Array.concat(classes, ["badge--dismissible"]) : classes
  let classes = props.disabled ? Array.concat(classes, ["badge--disabled"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let dismissIconSvg = `<svg width="12" height="12" viewBox="0 0 12 12" fill="none" aria-hidden="true"><path d="M1 1L11 11M11 1L1 11" stroke="currentColor" stroke-width="1.5" stroke-linecap="round"/></svg>`

let dismissButton = () => {
  let dismissAttributes = Dict.fromArray([
    ("aria-label", "Remove"),
    ("data-action", "udupi-badge#dismiss"),
  ])
  Button.render(
    Button.make(
      ~children=dismissIconSvg,
      ~className="badge__dismiss",
      ~attributes=dismissAttributes,
      ~variant=Button.Secondary,
      ~shape=Tokens.Shape.Text,
      ~size=Tokens.Size.Small,
    ),
  )
}

let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let disabledAttr = props.disabled ? ` aria-disabled="true"` : ""
  let interactive = props.dismissible && !props.disabled
  let controllerAttr = interactive ? ` data-controller="udupi-badge"` : ""
  let iconHtml = switch props.icon {
  | Some(value) => `<span class="badge__icon" aria-hidden="true">${value}</span>`
  | None => ""
  }
  let dismissHtml = interactive ? dismissButton() : ""
  let attributes = Core.serializeAttributes(props.attributes)

  `<span${id} class="${Core.escapeAttribute(
      badgeClass(props),
    )}"${ariaLabelAttr}${disabledAttr}${controllerAttr}${attributes}>${iconHtml}<span class="badge__text">${props.children}</span>${dismissHtml}</span>`
}

type groupProps = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  ariaLabel?: string,
  children: string,
}

let makeGroup = (
  ~children,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~ariaLabel=?,
): groupProps => {
  ?id,
  ?className,
  attributes,
  ?ariaLabel,
  children,
}

let groupClass = (props: groupProps): string =>
  switch props.className {
  | Some(value) => `badge-group ${value}`
  | None => "badge-group"
  }

let group = (props: groupProps): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<div${id} class="${Core.escapeAttribute(
      groupClass(props),
    )}" role="group"${ariaLabelAttr}${attributes}>${props.children}</div>`
}
