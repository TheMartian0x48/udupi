type variant =
  | Plain
  | Bullet
  | Number
  | Icon

let variantToClass = variant =>
  switch variant {
  | Plain => "list--plain"
  | Bullet => "list--bulleted"
  | Number => "list--numbered"
  | Icon => "list--icon"
  }

// This component always emits an explicit size class (never Button's "no
// class, fall back to the base rule" pattern) — Medium collapses onto the
// same "md" class as Default since they're the same visual size here.
let sizeToClass = size =>
  switch size {
  | Tokens.Size.Default | Tokens.Size.Medium => "list--md"
  | Tokens.Size.Small => "list--sm"
  | Tokens.Size.Large => "list--lg"
  }

type radius =
  | Default
  | NoRadius

let radiusToClass = radius =>
  switch radius {
  | Default => ""
  | NoRadius => "list--radius-none"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  variant: variant,
  size: Tokens.Size.t,
  radius: radius,
  divided: bool,
  ariaLabel?: string,
  children: array<string>,
}

let make = (
  ~children,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~variant=Plain,
  ~size=Tokens.Size.Default,
  ~radius=Default,
  ~divided=false,
  ~ariaLabel=?,
): props => {
  ?id,
  ?className,
  attributes,
  variant,
  size,
  radius,
  divided,
  ?ariaLabel,
  children,
}

let listClass = (props: props): string => {
  let classes = [
    "list",
    radiusToClass(props.radius),
    variantToClass(props.variant),
    sizeToClass(props.size),
  ]
  let classes = props.divided ? Array.concat(classes, ["list--divided"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let render = (props: props): string => {
  let tag = props.variant == Number ? "ol" : "ul"
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<${tag}${id} class="${Core.escapeAttribute(
      listClass(props),
    )}"${ariaLabelAttr}${attributes}>${props.children->Array.join("")}</${tag}>`
}

type itemProps = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  // Raw markup, same convention as Badge's optional `icon` prop — the
  // caller renders its own Icon (or any markup) and passes the string.
  icon?: string,
  active: bool,
  disabled: bool,
  children: string,
}

let makeItem = (
  ~children,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~icon=?,
  ~active=false,
  ~disabled=false,
): itemProps => {
  ?id,
  ?className,
  attributes,
  ?icon,
  active,
  disabled,
  children,
}

let itemClass = (props: itemProps): string => {
  let classes = ["list__item"]
  let classes = props.active ? Array.concat(classes, ["list__item--active"]) : classes
  let classes = props.disabled ? Array.concat(classes, ["list__item--disabled"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let renderItem = (props: itemProps): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let disabledAttr = props.disabled ? ` aria-disabled="true"` : ""
  let iconHtml = switch props.icon {
  | Some(value) => `<span class="list__icon" aria-hidden="true">${value}</span>`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<li${id} class="${Core.escapeAttribute(
      itemClass(props),
    )}"${disabledAttr}${attributes}>${iconHtml}<span class="list__content">${props.children}</span></li>`
}
