type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  defaultValue?: string,
}

let make = (~id=?, ~className=?, ~attributes=Dict.make(), ~defaultValue=?): props => {
  ?id,
  ?className,
  attributes,
  ?defaultValue,
}

let tabsClass = (props: props): string => {
  let classes = ["tabs"]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Root component for creating layered content views. Implements the
// WAI-ARIA Tabs pattern with full keyboard support, backed by the
// "udupi-tabs" Stimulus controller — see src/controllers/TabsController.mjs.
let render = (props: props, children: string): string => {
  let id = Core.uniqueId(props.id, "tabs")
  let defaultValue = props.defaultValue->Option.getOr("")
  let attributes = Core.serializeAttributes(props.attributes)

  `<div id="${Core.escapeAttribute(id)}" class="${Core.escapeAttribute(
      tabsClass(props),
    )}" data-controller="udupi-tabs" data-udupi-tabs-active-value="${Core.escapeAttribute(
      defaultValue,
    )}"${attributes}>${children}</div>`
}

module List = {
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

  let listClass = (props: props): string => {
    let classes = ["tabs__list"]
    let classes = switch props.className {
    | Some(value) => Array.concat(classes, [value])
    | None => classes
    }
    classes->Array.filter(value => value != "")->Array.join(" ")
  }

  // Contains the interactive triggers for the tab interface.
  let render = (props: props, children: string): string => {
    let id = switch props.id {
    | Some(value) => ` id="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let attributes = Core.serializeAttributes(props.attributes)

    `<div${id} class="${Core.escapeAttribute(
        listClass(props),
      )}" role="tablist"${attributes}>${children}</div>`
  }
}

module Trigger = {
  type props = {
    id?: string,
    className?: string,
    attributes: dict<string>,
    value?: string,
    disabled: bool,
    ariaLabel?: string,
    // The active tab's value, resolved by the caller: pass the same value
    // used as Tabs' ~defaultValue here, so the initial render matches what
    // the udupi-tabs controller settles on client-side.
    activeValue?: string,
  }

  let make = (
    ~id=?,
    ~className=?,
    ~attributes=Dict.make(),
    ~value=?,
    ~disabled=false,
    ~ariaLabel=?,
    ~activeValue=?,
  ): props => {
    ?id,
    ?className,
    attributes,
    ?value,
    disabled,
    ?ariaLabel,
    ?activeValue,
  }

  let triggerClass = (props: props): string => {
    let classes = ["tabs__trigger"]
    let classes = switch props.className {
    | Some(value) => Array.concat(classes, [value])
    | None => classes
    }
    classes->Array.filter(value => value != "")->Array.join(" ")
  }

  // The button that activates a specific tab panel. Initial active state is
  // resolved by comparing `value` against `activeValue`; runtime state is
  // managed by the udupi-tabs Stimulus controller.
  let render = (props: props, children: string): string => {
    let value = props.value->Option.getOr("")
    let isActive = switch props.activeValue {
    | Some(active) => active != "" && active == value
    | None => false
    }
    let tabId = Core.uniqueId(props.id, `tab-${value}`)
    let panelId = `panel-${value}`
    let dataState = isActive ? "active" : "inactive"
    let ariaSelected = isActive ? "true" : "false"
    let tabIndex = isActive ? "0" : "-1"
    let disabledAttr = props.disabled ? " disabled" : ""
    let ariaLabelAttr = switch props.ariaLabel {
    | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let attributes = Core.serializeAttributes(props.attributes)

    `<button type="button" role="tab" id="${Core.escapeAttribute(
        tabId,
      )}" class="${Core.escapeAttribute(triggerClass(props))}" data-value="${Core.escapeAttribute(
        value,
      )}" data-state="${dataState}" data-udupi-tabs-target="trigger" aria-selected="${ariaSelected}" tabindex="${tabIndex}" aria-controls="${Core.escapeAttribute(
        panelId,
      )}" data-action="click->udupi-tabs#select keydown->udupi-tabs#navigate"${disabledAttr}${ariaLabelAttr}${attributes}>${children}</button>`
  }
}

module Content = {
  type props = {
    id?: string,
    className?: string,
    attributes: dict<string>,
    value?: string,
    // See Trigger.props.activeValue.
    activeValue?: string,
  }

  let make = (~id=?, ~className=?, ~attributes=Dict.make(), ~value=?, ~activeValue=?): props => {
    ?id,
    ?className,
    attributes,
    ?value,
    ?activeValue,
  }

  let contentClass = (props: props): string => {
    let classes = ["tabs__content"]
    let classes = switch props.className {
    | Some(value) => Array.concat(classes, [value])
    | None => classes
    }
    classes->Array.filter(value => value != "")->Array.join(" ")
  }

  // The panel associated with a tab trigger. Initial active state is
  // resolved at render time; hidden inactive panels are hidden via the
  // `hidden` attribute without requiring JavaScript.
  let render = (props: props, children: string): string => {
    let value = props.value->Option.getOr("")
    let isActive = switch props.activeValue {
    | Some(active) => active != "" && active == value
    | None => false
    }
    let panelId = Core.uniqueId(props.id, `panel-${value}`)
    let tabId = `tab-${value}`
    let dataState = isActive ? "active" : "inactive"
    let hiddenAttr = isActive ? "" : " hidden"
    let attributes = Core.serializeAttributes(props.attributes)

    `<div id="${Core.escapeAttribute(panelId)}" role="tabpanel" class="${Core.escapeAttribute(
        contentClass(props),
      )}" data-value="${Core.escapeAttribute(
        value,
      )}" data-state="${dataState}" data-udupi-tabs-target="panel" aria-labelledby="${Core.escapeAttribute(
        tabId,
      )}" tabindex="0"${hiddenAttr}${attributes}>${children}</div>`
  }
}
