// Local two-value radius, same convention as Alert/Tooltip/ListGroup/
// Checkbox/Accordion — Tokens.Radius's Round/Pill don't make sense here.
type radius =
  | Default
  | NoRadius

type optionItem = {
  value: string,
  label: string,
}

let makeOption = (~value, ~label): optionItem => {value, label}

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  name?: string,
  placeholder?: string,
  label?: string,
  value?: string,
  disabled: bool,
  required: bool,
  error: bool,
  options: array<optionItem>,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~radius=Default,
  ~name=?,
  ~placeholder=?,
  ~label=?,
  ~value=?,
  ~disabled=false,
  ~required=false,
  ~error=false,
  ~options=[],
): props => {
  ?id,
  ?className,
  attributes,
  radius,
  ?name,
  ?placeholder,
  ?label,
  ?value,
  disabled,
  required,
  error,
  options,
}

let radiusToClass = radius =>
  switch radius {
  | Default => ""
  | NoRadius => "autocomplete--radius-none"
  }

let autocompleteClass = (props: props): string => {
  let classes = [
    "autocomplete",
    radiusToClass(props.radius),
    props.disabled ? "autocomplete--disabled" : "",
  ]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Hand-rolled rather than a generic JSON encoder, since the shape is fixed
// and simple — avoids pulling in JSON.stringify for two string fields.
let escapeJsonString = value =>
  value->String.replaceAll("\\", "\\\\")->String.replaceAll("\"", "\\\"")

let optionToJson = (opt: optionItem): string =>
  `{"value":"${escapeJsonString(opt.value)}","label":"${escapeJsonString(opt.label)}"}`

let optionsToJson = (options: array<optionItem>): string =>
  "[" ++ options->Array.map(optionToJson)->Array.join(",") ++ "]"

// Default chevron, same convention as Accordion's default icon — raw
// markup, so the caller could swap it via `attributes`/`className` if
// ever needed, without the component owning an Icon dependency beyond this.
let chevronIcon = Icon.render(Icon.make(~name="caret-down", ~weight=Icon.Weight.Bold))

let render = (props: props): string => {
  let uid = Core.uniqueId(props.id, "ac")
  let listboxId = `autocomplete-listbox-${uid}`

  let nameAttr = switch props.name {
  | Some(value) => ` name="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let placeholderAttr = switch props.placeholder {
  | Some(value) => ` placeholder="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let disabledAttr = props.disabled ? " disabled" : ""
  let requiredAttr = props.required ? " required" : ""
  let ariaLabelAttr = switch (props.label, props.placeholder) {
  | (Some(value), _) => ` aria-label="${Core.escapeAttribute(value)}"`
  | (None, Some(value)) => ` aria-label="${Core.escapeAttribute(value)}"`
  | (None, None) => ""
  }
  let errorClass = props.error ? " autocomplete__input--error" : ""
  let menuAriaLabelAttr = switch props.label {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let initialValue = switch props.value {
  | Some(value) => value
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<div id="${Core.escapeAttribute(uid)}" class="${Core.escapeAttribute(
      autocompleteClass(props),
    )}" data-controller="udupi-autocomplete" data-udupi-autocomplete-options-value="${Core.escapeAttribute(
      optionsToJson(props.options),
    )}" data-udupi-autocomplete-initial-value="${Core.escapeAttribute(
      initialValue,
    )}" data-action="click@window->udupi-autocomplete#clickOutside"${attributes}><div class="autocomplete__control"><input data-udupi-autocomplete-target="input" type="text" class="autocomplete__input${errorClass}"${nameAttr}${placeholderAttr}${disabledAttr}${requiredAttr}${ariaLabelAttr} autocomplete="off" role="combobox" aria-haspopup="listbox" aria-expanded="false" aria-controls="${listboxId}" data-action="input->udupi-autocomplete#search keydown->udupi-autocomplete#navigate focus->udupi-autocomplete#focusOpen" /><div class="autocomplete__indicator">${chevronIcon}</div></div><ul id="${listboxId}" data-udupi-autocomplete-target="menu" class="autocomplete__menu" role="listbox"${menuAriaLabelAttr} hidden data-action="click->udupi-autocomplete#selectItem mouseover->udupi-autocomplete#highlightItem"></ul><div data-udupi-autocomplete-target="announcer" class="visually-hidden" aria-live="polite" aria-atomic="true"></div></div>`
}
