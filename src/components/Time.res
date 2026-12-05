type format =
  | Iso
  | IsoTime
  | Human
  | HumanTime

let formatToString = format =>
  switch format {
  | Iso => "iso"
  | IsoTime => "iso_time"
  | Human => "human"
  | HumanTime => "human_time"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  value: Date.t,
  format?: format,
}

let make = (~value, ~id=?, ~className=?, ~attributes=Dict.make(), ~format=?): props => {
  ?id,
  ?className,
  attributes,
  value,
  ?format,
}

let timeClass = (props: props): string => {
  let classes = ["time"]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// The server-rendered content is the raw ISO string; TimeController reformats
// it client-side via Intl.DateTimeFormat once a format is given — see
// src/controllers/TimeController.mjs.
let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let iso = props.value->Date.toISOString
  let controllerAttr = switch props.format {
  | Some(_) => ` data-controller="udupi-time"`
  | None => ""
  }
  let formatAttr = switch props.format {
  | Some(value) => ` data-format="${formatToString(value)}"`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<time${id} class="${Core.escapeAttribute(
      timeClass(props),
    )}" datetime="${iso}"${controllerAttr}${formatAttr}${attributes}>${iso}</time>`
}
