type variant =
  | Horizontal
  | Vertical

let variantToClass = variant =>
  switch variant {
  | Horizontal => "divider--horizontal"
  | Vertical => "divider--vertical"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  variant: variant,
  label?: string,
}

let make = (~id=?, ~className=?, ~attributes=Dict.make(), ~variant=Horizontal, ~label=?): props => {
  ?id,
  ?className,
  attributes,
  variant,
  ?label,
}

let dividerClass = (props: props): string => {
  let classes = [
    "divider",
    variantToClass(props.variant),
    props.label != None ? "divider--labelled" : "",
  ]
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
  let className = Core.escapeAttribute(dividerClass(props))
  let attributes = Core.serializeAttributes(props.attributes)

  switch props.variant {
  | Vertical =>
    `<div${id} class="${className}" role="separator" aria-orientation="vertical"${attributes}></div>`
  | Horizontal =>
    switch props.label {
    | Some(value) =>
      `<div${id} class="${className}" role="separator" aria-orientation="horizontal"${attributes}><div class="divider__line"></div><div class="divider__label">${Core.escapeAttribute(
          value,
        )}</div><div class="divider__line"></div></div>`
    | None => `<hr${id} class="${className}"${attributes} />`
    }
  }
}
