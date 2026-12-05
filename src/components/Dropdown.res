type radius =
  | Default
  | NoRadius

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  label: string,
  right: bool,
  ariaLabel?: string,
}

let make = (
  ~label,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~radius=Default,
  ~right=false,
  ~ariaLabel=?,
): props => {
  ?id,
  ?className,
  attributes,
  radius,
  label,
  right,
  ?ariaLabel,
}

let dropdownClass = (props: props): string => {
  let classes = ["dropdown"]
  let classes = switch props.radius {
  | Default => classes
  | NoRadius => Array.concat(classes, ["dropdown--radius-none"])
  }
  let classes = props.right ? Array.concat(classes, ["dropdown--right"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Renders a collapsible menu using the native details/summary pattern, with
// a trigger button that reveals a menu of items when clicked. Backed by the
// "udupi-dropdown" Stimulus controller, which keeps the trigger's
// aria-expanded in sync with the details element's open state — see
// src/controllers/DropdownController.mjs.
let render = (props: props, children: string): string => {
  let dropdownId = Core.uniqueId(props.id, "dd")
  let menuId = `${dropdownId}-menu`
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let arrowIcon = Icon.render(Icon.make(~name="caret-down", ~weight=Icon.Weight.Bold))
  let attributes = Core.serializeAttributes(props.attributes)

  `<details id="${Core.escapeAttribute(dropdownId)}" class="${Core.escapeAttribute(
      dropdownClass(props),
    )}" data-controller="udupi-dropdown"${attributes}><summary class="btn btn--secondary btn--text btn--md dropdown__trigger" aria-expanded="false" aria-controls="${Core.escapeAttribute(
      menuId,
    )}" aria-haspopup="menu"${ariaLabelAttr}><span>${Core.escapeAttribute(
      props.label,
    )}</span><span class="dropdown__arrow" aria-hidden="true">${arrowIcon}</span></summary><div id="${Core.escapeAttribute(
      menuId,
    )}" class="dropdown__menu" role="menu">${children}</div></details>`
}

module Item = {
  type props = {
    id?: string,
    className?: string,
    attributes: dict<string>,
    href?: string,
    label: string,
    icon?: string,
    danger: bool,
    ariaLabel?: string,
  }

  let make = (
    ~label,
    ~id=?,
    ~className=?,
    ~attributes=Dict.make(),
    ~href=?,
    ~icon=?,
    ~danger=false,
    ~ariaLabel=?,
  ): props => {
    ?id,
    ?className,
    attributes,
    ?href,
    label,
    ?icon,
    danger,
    ?ariaLabel,
  }

  let itemClass = (props: props): string => {
    let classes = ["dropdown__item"]
    let classes = props.danger ? Array.concat(classes, ["dropdown__item--danger"]) : classes
    let classes = switch props.className {
    | Some(value) => Array.concat(classes, [value])
    | None => classes
    }
    classes->Array.filter(value => value != "")->Array.join(" ")
  }

  // Renders a single actionable item within a dropdown menu. Pass ~href for
  // navigation links, or omit it and use ~attributes for click handling.
  let render = (props: props): string => {
    let id = switch props.id {
    | Some(value) => ` id="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let ariaLabelAttr = switch props.ariaLabel {
    | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let iconHtml = switch props.icon {
    | Some(value) => `<span class="dropdown__item-icon" aria-hidden="true">${value}</span>`
    | None => ""
    }
    let className = Core.escapeAttribute(itemClass(props))
    let attributes = Core.serializeAttributes(props.attributes)
    let label = Core.escapeAttribute(props.label)

    switch props.href {
    | Some(value) =>
      `<a${id} href="${Core.escapeAttribute(
          value,
        )}" class="${className}" role="menuitem"${ariaLabelAttr}${attributes}>${iconHtml}${label}</a>`
    | None =>
      `<button${id} class="${className}" type="button" role="menuitem"${ariaLabelAttr}${attributes}>${iconHtml}${label}</button>`
    }
  }
}

module Divider = {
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

  let dividerClass = (props: props): string => {
    let classes = ["dropdown__divider"]
    let classes = switch props.className {
    | Some(value) => Array.concat(classes, [value])
    | None => classes
    }
    classes->Array.filter(value => value != "")->Array.join(" ")
  }

  // Renders a horizontal separator within a dropdown menu.
  let render = (props: props): string => {
    let id = switch props.id {
    | Some(value) => ` id="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let attributes = Core.serializeAttributes(props.attributes)

    `<hr${id} class="${Core.escapeAttribute(dividerClass(props))}"${attributes}/>`
  }
}

module Label = {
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

  let labelClass = (props: props): string => {
    let classes = ["dropdown__label"]
    let classes = switch props.className {
    | Some(value) => Array.concat(classes, [value])
    | None => classes
    }
    classes->Array.filter(value => value != "")->Array.join(" ")
  }

  // Renders a non-interactive group label within a dropdown menu.
  let render = (props: props, children: string): string => {
    let id = switch props.id {
    | Some(value) => ` id="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let attributes = Core.serializeAttributes(props.attributes)

    `<div${id} class="${Core.escapeAttribute(
        labelClass(props),
      )}" role="presentation"${attributes}>${children}</div>`
  }
}
