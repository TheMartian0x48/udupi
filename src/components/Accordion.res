type variant =
  | Basic
  | Border
  | Flush

type itemProp = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  title: string,
  content: string,
  isOpen: bool,
}

type prop = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: Tokens.Radius.t,
  variant: variant,
  icon: string,
  items: array<itemProp>,
}

// Matches Badge/ListGroup's convention: `icon` is raw markup the caller
// renders itself (via Icon.render or otherwise) — this default just saves
// every call site from having to pass the same chevron.
let defaultIcon = Icon.render(Icon.make(~name="caret-down", ~weight=Icon.Weight.Bold))

let makeItem = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~title,
  ~content,
  ~isOpen=false,
): itemProp => {
  ?id,
  ?className,
  attributes,
  title,
  content,
  isOpen,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~radius=Tokens.Radius.Default,
  ~variant=Basic,
  ~icon=defaultIcon,
  ~items,
): prop => {
  ?id,
  ?className,
  attributes,
  radius,
  variant,
  icon,
  items,
}

let variantToClass = variant =>
  switch variant {
  | Basic => "accordion--basic"
  | Border => "accordion--bordered"
  | Flush => "accordion--flush"
  }

let radiusToClass = radius =>
  switch radius {
  | Tokens.Radius.None => "accordion--radius-none"
  | Tokens.Radius.Default | Tokens.Radius.Round | Tokens.Radius.Pill => ""
  }

let accordionClass = (prop: prop): string => {
  let classes = ["accordion", radiusToClass(prop.radius), variantToClass(prop.variant)]
  let classes = switch prop.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let itemClass = (item: itemProp): string => {
  let classes = ["accordion__item"]
  let classes = switch item.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let renderItem = (icon: string, item: itemProp): string => {
  let id = switch item.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let openAttr = item.isOpen ? " open" : ""
  let attributes = Core.serializeAttributes(item.attributes)

  `<details${id} class="${Core.escapeAttribute(
      itemClass(item),
    )}"${openAttr}${attributes}><summary class="accordion__summary"><span class="accordion__title">${Core.escapeAttribute(
      item.title,
    )}</span><div class="accordion__icon" aria-hidden="true">${icon}</div></summary><div class="accordion__content" role="region"><div class="accordion__body">${Core.escapeAttribute(
      item.content,
    )}</div></div></details>`
}

let render = (prop: prop): string => {
  let id = switch prop.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let attributes = Core.serializeAttributes(prop.attributes)
  let itemsHtml = prop.items->Array.map(item => renderItem(prop.icon, item))->Array.join("")

  `<div${id} class="${Core.escapeAttribute(accordionClass(prop))}"${attributes}>${itemsHtml}</div>`
}
