let sizeToTrackClass = size =>
  switch size {
  | Tokens.Size.Small => "switch-track--sm"
  | Tokens.Size.Medium => "switch-track--md"
  | Tokens.Size.Large => "switch-track--lg"
  | Tokens.Size.Default => ""
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  size: Tokens.Size.t,
  name?: string,
  label?: string,
  description?: string,
  checked: bool,
  disabled: bool,
  required: bool,
  error: bool,
  ariaLabel?: string,
  ariaDescribedBy?: string,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~size=Tokens.Size.Default,
  ~name=?,
  ~label=?,
  ~description=?,
  ~checked=false,
  ~disabled=false,
  ~required=false,
  ~error=false,
  ~ariaLabel=?,
  ~ariaDescribedBy=?,
): props => {
  ?id,
  ?className,
  attributes,
  size,
  ?name,
  ?label,
  ?description,
  checked,
  disabled,
  required,
  error,
  ?ariaLabel,
  ?ariaDescribedBy,
}

let switchContainerClass = (props: props): string => {
  let classes = [
    "switch-container",
    props.disabled ? "switch-container--disabled" : "",
    props.error ? "switch-container--error" : "",
  ]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let switchTrackClass = (props: props): string =>
  ["switch-track", sizeToTrackClass(props.size)]
  ->Array.filter(value => value != "")
  ->Array.join(" ")

let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let nameAttr = switch props.name {
  | Some(value) => ` name="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let checkedAttr = props.checked ? " checked" : ""
  let disabledAttr = props.disabled ? " disabled" : ""
  let requiredAttr = props.required ? " required" : ""
  let invalidAttr = props.error ? ` aria-invalid="true"` : ""
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaDescribedByAttr = switch props.ariaDescribedBy {
  | Some(value) => ` aria-describedby="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let labelHtml = switch props.label {
  | Some(value) => `<span class="switch-label">${Core.escapeAttribute(value)}</span>`
  | None => ""
  }
  let descriptionHtml = switch props.description {
  | Some(value) => `<span class="switch-description">${Core.escapeAttribute(value)}</span>`
  | None => ""
  }
  let content = switch (props.label, props.description) {
  | (None, None) => ""
  | _ => `<span class="switch-content">${labelHtml}${descriptionHtml}</span>`
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<label class="${Core.escapeAttribute(
      switchContainerClass(props),
    )}"><input type="checkbox" role="switch" class="switch-input"${id}${nameAttr}${checkedAttr}${disabledAttr}${requiredAttr}${invalidAttr}${ariaLabelAttr}${ariaDescribedByAttr}${attributes} /><span class="${Core.escapeAttribute(
      switchTrackClass(props),
    )}"><span class="switch-thumb"></span></span>${content}</label>`
}
