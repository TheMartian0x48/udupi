type variant =
  | Success
  | Warning
  | Danger
  | Info

let variantToClass = variant =>
  switch variant {
  | Success => "alert--success"
  | Warning => "alert--warning"
  | Danger => "alert--danger"
  | Info => "alert--info"
  }

let variantToIconName = variant =>
  switch variant {
  | Success => "check-circle"
  | Warning => "warning"
  | Danger => "x-circle"
  | Info => "info"
  }

let shapeToClass = shape => `alert--${Tokens.Shape.toString(shape)}`

type radius =
  | Default
  | NoRadius

let radiusToClass = radius =>
  switch radius {
  | Default => ""
  | NoRadius => "alert--radius-none"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  variant: variant,
  shape: Tokens.Shape.t,
  radius: radius,
  title?: string,
  hideIcon: bool,
  dismissible: bool,
  dismissTimeout?: int,
  ariaLabel?: string,
  children: string,
  dismisslbeProps: option<Button.props>,
}

let make = (
  ~children,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~variant=Info,
  ~shape=Tokens.Shape.Soft,
  ~radius=Default,
  ~title=?,
  ~hideIcon=false,
  ~dismissible=false,
  ~dismissTimeout=?,
  ~ariaLabel=?,
  ~dismisslbeProps=?,
): props => {
  ?id,
  ?className,
  attributes,
  variant,
  shape,
  radius,
  ?title,
  hideIcon,
  dismissible,
  ?dismissTimeout,
  ?ariaLabel,
  children,
  dismisslbeProps,
}

let alertClass = (props: props): string => {
  let classes = [
    "alert",
    radiusToClass(props.radius),
    variantToClass(props.variant),
    shapeToClass(props.shape),
  ]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Urgent variants use the assertive "alert" role; the rest use the
// polite "status" role, matching how screen readers interrupt (or don't).
let ariaRole = (props: props): string =>
  switch props.variant {
  | Danger | Warning => "alert"
  | Success | Info => "status"
  }

let defaultDismissButtonProps = () => {
  let dismissAttributes = Dict.fromArray([
    ("aria-label", "Dismiss"),
    ("data-action", "udupi-alert#dismiss"),
  ])
  Button.make(
    ~children=Icon.render(Icon.make(~name="x", ~weight=Icon.Weight.Bold)),
    ~className="alert__close",
    ~attributes=dismissAttributes,
    ~variant=Button.Secondary,
    ~shape=Tokens.Shape.Text,
    ~size=Tokens.Size.Default,
  )
}

let dismissButton = (props: props) =>
  Button.render(props.dismisslbeProps->Option.getOr(defaultDismissButtonProps()))

let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let isInteractive = props.dismissible || props.dismissTimeout->Option.isSome
  let controllerAttr = isInteractive
    ? ` data-controller="udupi-alert" data-udupi-alert-timeout-value="${props.dismissTimeout
        ->Option.getOr(0)
        ->Int.toString}" data-action="keydown.Escape@window->udupi-alert#maybeEscape"`
    : ""
  let iconHtml = props.hideIcon
    ? ""
    : `<span class="alert__icon">${Icon.render(
          Icon.make(~name=variantToIconName(props.variant), ~weight=Icon.Weight.Fill),
        )}</span>`
  let titleHtml = switch props.title {
  | Some(value) => `<h4 class="alert__title">${Core.escapeAttribute(value)}</h4>`
  | None => ""
  }
  let closeHtml = props.dismissible
    ? `<div class="alert__close-container">${dismissButton(props)}</div>`
    : ""
  let attributes = Core.serializeAttributes(props.attributes)

  `<div${id} class="${Core.escapeAttribute(alertClass(props))}" role="${ariaRole(
      props,
    )}" aria-atomic="true"${ariaLabelAttr}${controllerAttr}${attributes}>${iconHtml}<div class="alert__content">${titleHtml}<div class="alert__body">${props.children}</div></div>${closeHtml}</div>`
}
