type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  name?: string,
  label?: string,
  value: float,
  min: float,
  max: float,
  step: float,
  showValue: bool,
  disabled: bool,
  ariaLabel?: string,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~name=?,
  ~label=?,
  ~value=0.0,
  ~min=0.0,
  ~max=100.0,
  ~step=1.0,
  ~showValue=false,
  ~disabled=false,
  ~ariaLabel=?,
): props => {
  ?id,
  ?className,
  attributes,
  ?name,
  ?label,
  value,
  min,
  max,
  step,
  showValue,
  disabled,
  ?ariaLabel,
}

let sliderClass = (props: props): string => {
  let classes = ["slider"]
  let classes = props.disabled ? Array.concat(classes, ["slider--disabled"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Formats a number as an integer when it has no fractional part, or as a
// fixed-point decimal with 2 digits otherwise.
let fmtFloat = (value: float): string =>
  value == Math.trunc(value) ? Float.toString(value) : value->Float.toFixed(~digits=2)

// Returns the inline CSS custom property "--slider-pct: X%" representing the
// slider's progress percentage. Returns an empty string when max <= min.
let pctStyle = (value: float, min: float, max: float): string =>
  if max <= min {
    ""
  } else {
    let pct = Math.round((value -. min) /. (max -. min) *. 100.0)->Float.toInt
    `--slider-pct: ${Int.toString(pct)}%`
  }

// Renders a customizable range input with optional value display.
let render = (props: props): string => {
  let valStr = fmtFloat(props.value)
  let minStr = fmtFloat(props.min)
  let maxStr = fmtFloat(props.max)
  let stepStr = fmtFloat(props.step)
  let pctStr = pctStyle(props.value, props.min, props.max)

  let header = switch (props.label, props.showValue) {
  | (None, false) => ""
  | _ => {
      let forAttr = switch props.id {
      | Some(value) => ` for="${Core.escapeAttribute(value)}"`
      | None => ""
      }
      let labelHtml = switch props.label {
      | Some(value) =>
        `<label${forAttr} class="slider-label">${Core.escapeAttribute(value)}</label>`
      | None => ""
      }
      let valueHtml = props.showValue
        ? `<span class="slider-value" aria-live="polite">${valStr}</span>`
        : ""
      `<div class="slider-header">${labelHtml}${valueHtml}</div>`
    }
  }

  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let nameAttr = switch props.name {
  | Some(value) => ` name="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let disabledAttr = props.disabled ? " disabled" : ""
  let styleAttr = pctStr == "" ? "" : ` style="${Core.escapeAttribute(pctStr)}"`
  let attributes = Core.serializeAttributes(props.attributes)

  `<div class="slider-container">${header}<input type="range"${id}${nameAttr} class="${Core.escapeAttribute(
      sliderClass(props),
    )}" min="${minStr}" max="${maxStr}" step="${stepStr}" value="${valStr}"${ariaLabelAttr}${disabledAttr}${styleAttr} data-controller="udupi-slider" data-action="input->udupi-slider#update"${attributes} /></div>`
}
