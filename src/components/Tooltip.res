type radius =
  | Default
  | NoRadius

let radiusToClass = radius =>
  switch radius {
  | Default => ""
  | NoRadius => "tooltip--radius-none"
  }

let positionToClass = position => `tooltip--${Tokens.Position.toString(position)}`

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  content: string,
  position: Tokens.Position.t,
  radius: radius,
  children: string,
}

let make = (
  ~children,
  ~content,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~position=Tokens.Position.Top,
  ~radius=Default,
): props => {
  ?id,
  ?className,
  attributes,
  content,
  position,
  radius,
  children,
}

let wrapperClass = (props: props): string => {
  let classes = ["tooltip-wrapper", radiusToClass(props.radius), positionToClass(props.position)]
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
  let contentId = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}-content"`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<div${id} class="${Core.escapeAttribute(
      wrapperClass(props),
    )}"${attributes}>${props.children}<span class="tooltip__content" role="tooltip"${contentId}>${Core.escapeAttribute(
      props.content,
    )}</span></div>`
}
