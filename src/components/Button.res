type kind =
  | Button
  | Submit
  | Reset

let kindToString = kind =>
  switch kind {
  | Button => "button"
  | Submit => "submit"
  | Reset => "reset"
  }

type variant =
  | Primary
  | Secondary
  | Danger

let variantToClass = variant =>
  switch variant {
  | Primary => "btn--primary"
  | Secondary => "btn--secondary"
  | Danger => "btn--danger"
  }

let shapeToClass = shape => `btn--${Tokens.Shape.toString(shape)}`

let radiusToClass = radius =>
  switch radius {
  | Tokens.Radius.Default => "btn--radius-default"
  | Tokens.Radius.Round | Tokens.Radius.Pill => `btn--${Tokens.Radius.toString(radius)}`
  | Tokens.Radius.None => "btn--radius-none"
  }

let sizeToClass = size =>
  switch size {
  | Tokens.Size.Default => ""
  | Tokens.Size.Small | Tokens.Size.Medium | Tokens.Size.Large =>
    `btn--${Tokens.Size.toString(size)}`
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  variant: variant,
  size: Tokens.Size.t,
  radius: Tokens.Radius.t,
  shape: Tokens.Shape.t,
  kind: kind,
  disabled: bool,
  autoFocus: bool,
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
  ~kind=Button,
  ~disabled=false,
  ~autoFocus=false,
): props => {
  ?id,
  ?className,
  attributes,
  variant,
  size,
  radius,
  shape,
  kind,
  disabled,
  autoFocus,
  children,
}

let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let className = switch props.className {
  | Some(value) => value
  | None => ""
  }
  let classes =
    [
      "btn",
      variantToClass(props.variant),
      shapeToClass(props.shape),
      radiusToClass(props.radius),
      sizeToClass(props.size),
      className,
    ]
    ->Array.filter(value => value != "")
    ->Array.join(" ")
  let disabled = props.disabled ? " disabled" : ""
  let autoFocus = props.autoFocus ? " autofocus" : ""
  let attributes = Core.serializeAttributes(props.attributes)
  let kind = kindToString(props.kind)

  `<button${id} type="${kind}" class="${Core.escapeAttribute(
      classes,
    )}"${disabled}${autoFocus}${attributes}>${props.children}</button>`
}
