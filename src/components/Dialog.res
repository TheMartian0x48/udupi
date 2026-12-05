type radius =
  | Default
  | NoRadius

// Tokens.Size has exactly four tiers, mapped onto the TS DialogSize scale
// (sm/md/lg/xl) in declaration order: Default takes "md" since that's this
// component's own default size, leaving Small/Medium/Large to cover the
// remaining sm/lg/xl tiers.
let sizeToClass = size =>
  switch size {
  | Tokens.Size.Default => "dialog--md"
  | Tokens.Size.Small => "dialog--sm"
  | Tokens.Size.Medium => "dialog--lg"
  | Tokens.Size.Large => "dialog--xl"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  title: string,
  description?: string,
  size: Tokens.Size.t,
}

let make = (
  ~title,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~radius=Default,
  ~description=?,
  ~size=Tokens.Size.Default,
): props => {
  ?id,
  ?className,
  attributes,
  radius,
  title,
  ?description,
  size,
}

let dialogClass = (props: props): string => {
  let classes = ["dialog"]
  let classes = switch props.radius {
  | Default => classes
  | NoRadius => Array.concat(classes, ["dialog--radius-none"])
  }
  let classes = Array.concat(classes, [sizeToClass(props.size)])
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let closeButton = () =>
  Button.render(
    Button.make(
      ~children=Icon.render(Icon.make(~name="x", ~weight=Icon.Weight.Bold)),
      ~className="dialog__close",
      ~attributes=Dict.fromArray([
        ("onclick", "this.closest('dialog').close()"),
        ("aria-label", "Close dialog"),
      ]),
      ~variant=Button.Secondary,
      ~shape=Tokens.Shape.Text,
      ~size=Tokens.Size.Small,
    ),
  )

// Renders a modal window using the native <dialog> element, which handles
// focus trapping, backdrop blocking, and Escape-to-close automatically.
// Open it from JS with document.getElementById(id).showModal().
let render = (props: props, children: string): string => {
  let dialogId = Core.uniqueId(props.id, "dlg")
  let titleId = `${dialogId}-title`
  let descId = `${dialogId}-desc`
  let describedByAttr = switch props.description {
  | Some(_) => ` aria-describedby="${Core.escapeAttribute(descId)}"`
  | None => ""
  }
  let descriptionHtml = switch props.description {
  | Some(value) =>
    `<p id="${Core.escapeAttribute(descId)}" class="dialog__description">${Core.escapeAttribute(
        value,
      )}</p>`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<dialog id="${Core.escapeAttribute(dialogId)}" class="${Core.escapeAttribute(
      dialogClass(props),
    )}" aria-labelledby="${Core.escapeAttribute(
      titleId,
    )}"${describedByAttr} aria-modal="true"${attributes}><div class="dialog__content"><div class="dialog__header"><h3 id="${Core.escapeAttribute(
      titleId,
    )}" class="dialog__title">${Core.escapeAttribute(
      props.title,
    )}</h3><div class="dialog__close-wrapper">${closeButton()}</div></div>${descriptionHtml}<div class="dialog__body">${children}</div></div></dialog>`
}

module Footer = {
  type props = {
    id?: string,
    className?: string,
    attributes: dict<string>,
  }

  let make = (~id=?, ~className=?, ~attributes=Dict.make()): props => {
    ?id,
    ?className,
    attributes,
  }

  let footerClass = (props: props): string => {
    let classes = ["dialog__footer"]
    let classes = switch props.className {
    | Some(value) => Array.concat(classes, [value])
    | None => classes
    }
    classes->Array.filter(value => value != "")->Array.join(" ")
  }

  // Renders a layout container for primary and secondary dialog actions.
  let render = (props: props, children: string): string => {
    let id = switch props.id {
    | Some(value) => ` id="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let attributes = Core.serializeAttributes(props.attributes)

    `<div${id} class="${Core.escapeAttribute(footerClass(props))}"${attributes}>${children}</div>`
  }
}
