type position =
  | Left
  | Right
  | Top
  | Bottom

let panelClass = position =>
  switch position {
  | Left => "drawer__panel drawer__panel--left"
  | Right => "drawer__panel drawer__panel--right"
  | Top => "drawer__panel drawer__panel--top"
  | Bottom => "drawer__panel drawer__panel--bottom"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  title?: string,
  description?: string,
  position: position,
  sizePercent: int,
  closeButtonProps?: Button.props,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~title=?,
  ~description=?,
  ~position=Right,
  ~sizePercent=25,
  ~closeButtonProps=?,
): props => {
  ?id,
  ?className,
  attributes,
  ?title,
  ?description,
  position,
  sizePercent,
  ?closeButtonProps,
}

let dialogClass = (props: props): string => {
  let classes = ["drawer"]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.join(" ")
}

let defaultCloseButtonProps = () =>
  Button.make(
    ~children=Icon.render(Icon.make(~name="x", ~weight=Icon.Weight.Bold)),
    ~className="drawer__close",
    ~attributes=Dict.fromArray([
      ("data-action", "click->udupi-drawer#close"),
      ("aria-label", "Close drawer"),
    ]),
    ~variant=Button.Secondary,
    ~shape=Tokens.Shape.Outline,
  )

let closeButton = (props: props) =>
  Button.render(props.closeButtonProps->Option.getOr(defaultCloseButtonProps()))

// Renders a slide-over panel using the native <dialog> element.
//
// Open it by dispatching a CustomEvent on window:
//   window.dispatchEvent(new CustomEvent("drawer:open", {detail: "<id>"}))
let render = (props: props, children: string): string => {
  let drawerId = Core.uniqueId(props.id, "drawer")
  let titleId = `${drawerId}-title`
  let descId = `${drawerId}-desc`
  let labelledByAttr = switch props.title {
  | Some(_) => ` aria-labelledby="${Core.escapeAttribute(titleId)}"`
  | None => ""
  }
  let describedByAttr = switch props.description {
  | Some(_) => ` aria-describedby="${Core.escapeAttribute(descId)}"`
  | None => ""
  }
  let titleHtml = switch props.title {
  | Some(value) =>
    `<h3 id="${Core.escapeAttribute(titleId)}" class="drawer__title">${Core.escapeAttribute(
        value,
      )}</h3>`
  | None => ""
  }
  let descriptionHtml = switch props.description {
  | Some(value) =>
    `<p id="${Core.escapeAttribute(descId)}" class="drawer__description">${Core.escapeAttribute(
        value,
      )}</p>`
  | None => ""
  }
  let sizeStyle = ` style="--drawer-size: ${Int.toString(props.sizePercent)}%"`
  let attributes = Core.serializeAttributes(props.attributes)

  `<dialog id="${Core.escapeAttribute(drawerId)}" class="${Core.escapeAttribute(
      dialogClass(props),
    )}" data-controller="udupi-drawer" data-action="click->udupi-drawer#backdropClick"${labelledByAttr}${describedByAttr}${attributes}><div class="${Core.escapeAttribute(
      panelClass(props.position),
    )}"${sizeStyle}><div class="drawer__header">${titleHtml}<div class="drawer__close-wrapper">${closeButton(
      props,
    )}</div></div>${descriptionHtml}<div class="drawer__body">${children}</div></div></dialog>`
}
