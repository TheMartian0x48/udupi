type radius =
  | Default
  | NoRadius

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  striped: bool,
  hover: bool,
  compact: bool,
  stickyHeader: bool,
  maxHeight?: string,
  header?: string,
  caption?: string,
  ariaLabel?: string,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~radius=Default,
  ~striped=false,
  ~hover=false,
  ~compact=false,
  ~stickyHeader=false,
  ~maxHeight=?,
  ~header=?,
  ~caption=?,
  ~ariaLabel=?,
): props => {
  ?id,
  ?className,
  attributes,
  radius,
  striped,
  hover,
  compact,
  stickyHeader,
  ?maxHeight,
  ?header,
  ?caption,
  ?ariaLabel,
}

let tableClass = (props: props): string => {
  let classes = ["table"]
  let classes = props.striped ? Array.concat(classes, ["table--striped"]) : classes
  let classes = props.hover ? Array.concat(classes, ["table--hover"]) : classes
  let classes = props.compact ? Array.concat(classes, ["table--compact"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let tableContainerClass = (props: props): string =>
  switch props.radius {
  | Default => "table-container"
  | NoRadius => "table-container table-container--radius-none"
  }

// Composition: "table-scroll" + [ " table-scroll--vertical" ] + [ " table-scroll--sticky-header" ]
let tableScrollClass = (props: props): string => {
  let classes = ["table-scroll"]
  let classes =
    props.maxHeight->Option.isSome ? Array.concat(classes, ["table-scroll--vertical"]) : classes
  let classes = props.stickyHeader
    ? Array.concat(classes, ["table-scroll--sticky-header"])
    : classes
  classes->Array.join(" ")
}

// Renders a responsive, themeable data table, wrapped in a scrollable container.
let render = (props: props, children: string): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaLabelAttr = switch props.ariaLabel {
  | Some(value) => ` aria-label="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let styleAttr = switch props.maxHeight {
  | Some(value) => ` style="--table-max-height: ${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let captionHtml = switch props.caption {
  | Some(value) => `<caption class="table__caption">${Core.escapeAttribute(value)}</caption>`
  | None => ""
  }
  let headHtml = switch props.header {
  | Some(value) => `<thead>${value}</thead>`
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<div class="${Core.escapeAttribute(
      tableContainerClass(props),
    )}"><div class="${Core.escapeAttribute(
      tableScrollClass(props),
    )}"${styleAttr}><table${id} class="${Core.escapeAttribute(
      tableClass(props),
    )}"${ariaLabelAttr}${attributes}>${captionHtml}${headHtml}${children}</table></div></div>`
}

module Header = {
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

  // Renders a <tr> element intended for use within a <thead>.
  let render = (props: props, children: string): string => {
    let id = switch props.id {
    | Some(value) => ` id="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let classAttr = switch props.className {
    | Some(value) => ` class="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let attributes = Core.serializeAttributes(props.attributes)

    `<tr${id}${classAttr}${attributes}>${children}</tr>`
  }
}

module Body = {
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

  // Renders a semantic <tbody> element.
  let render = (props: props, children: string): string => {
    let id = switch props.id {
    | Some(value) => ` id="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let classAttr = switch props.className {
    | Some(value) => ` class="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let attributes = Core.serializeAttributes(props.attributes)

    `<tbody${id}${classAttr}${attributes}>${children}</tbody>`
  }
}

module Row = {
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

  // Renders a semantic <tr> element for the table body.
  let render = (props: props, children: string): string => {
    let id = switch props.id {
    | Some(value) => ` id="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let classAttr = switch props.className {
    | Some(value) => ` class="${Core.escapeAttribute(value)}"`
    | None => ""
    }
    let attributes = Core.serializeAttributes(props.attributes)

    `<tr${id}${classAttr}${attributes}>${children}</tr>`
  }
}
