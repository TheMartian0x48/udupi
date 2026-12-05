module Weight = {
  type t =
    | Thin
    | Light
    | Regular
    | Bold
    | Fill
    | Duotone

  // The regular weight's class is bare "ph" (not "ph-regular"); see
  // @phosphor-icons/web's own class naming.
  let toClass = weight =>
    switch weight {
    | Thin => "ph-thin"
    | Light => "ph-light"
    | Regular => "ph"
    | Bold => "ph-bold"
    | Fill => "ph-fill"
    | Duotone => "ph-duotone"
    }
}

// Phosphor ships 1500+ icons, so names are plain strings (e.g. "address-book")
// rather than a variant — see https://phosphoricons.com for the full list.
type name = string

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  weight: Weight.t,
  name: name,
  ariaLabel?: string,
}

let make = (
  ~name,
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~weight=Weight.Regular,
  ~ariaLabel=?,
): props => {
  ?id,
  ?className,
  attributes,
  weight,
  name,
  ?ariaLabel,
}

let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let className = switch props.className {
  | Some(value) => value
  | None => ""
  }
  let classes =
    [Weight.toClass(props.weight), `ph-${props.name}`, className]
    ->Array.filter(value => value != "")
    ->Array.join(" ")
  let accessibility = switch props.ariaLabel {
  | Some(value) => ` role="img" aria-label="${Core.escapeAttribute(value)}"`
  | None => ` aria-hidden="true"`
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<i${id} class="${Core.escapeAttribute(classes)}"${accessibility}${attributes}></i>`
}
