type state =
  | Inactive
  | Active
  | Completed

type itemProps = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  title?: string,
  description?: string,
  state: state,
}

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  steps: array<itemProps>,
  vertical: bool,
  ariaLabel: string,
}

let makeItem = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~title=?,
  ~description=?,
  ~state=Inactive,
): itemProps => {
  ?id,
  ?className,
  attributes,
  ?title,
  ?description,
  state,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~steps=[],
  ~vertical=false,
  ~ariaLabel="Progress steps",
): props => {
  ?id,
  ?className,
  attributes,
  steps,
  vertical,
  ariaLabel,
}

let stepperClass = (props: props): string => {
  let classes = ["stepper", props.vertical ? "stepper--vertical" : "stepper--horizontal"]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

let stepItemClass = (item: itemProps): string => {
  let stateClass = switch item.state {
  | Active => "stepper__item--active"
  | Completed => "stepper__item--completed"
  | Inactive => "stepper__item--inactive"
  }
  let classes = ["stepper__item", stateClass]
  let classes = switch item.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Screen-reader-only state announcement for a step.
let stepStateLabel = state =>
  switch state {
  | Completed => "(completed)"
  | Active => "(current)"
  | Inactive => "(upcoming)"
  }

let checkIcon = Icon.render(Icon.make(~name="check", ~weight=Icon.Weight.Bold))

let renderItem = (item: itemProps, index: int, total: int): string => {
  let stepId = switch item.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let ariaCurrentAttr = switch item.state {
  | Active => ` aria-current="step"`
  | Inactive | Completed => ""
  }
  let indicator = switch item.state {
  | Completed => checkIcon
  | Active | Inactive => `<span>${Int.toString(index + 1)}</span>`
  }
  let descriptionHtml = switch item.description {
  | Some(value) => `<p class="stepper__description">${Core.escapeAttribute(value)}</p>`
  | None => ""
  }
  let title = switch item.title {
  | Some(value) => Core.escapeAttribute(value)
  | None => ""
  }
  let connector =
    index < total - 1 ? `<div class="stepper__connector" aria-hidden="true"></div>` : ""
  let attributes = Core.serializeAttributes(item.attributes)

  `<li${stepId} class="${Core.escapeAttribute(
      stepItemClass(item),
    )}"${ariaCurrentAttr}${attributes}><div class="stepper__indicator" aria-hidden="true">${indicator}</div><div class="stepper__content"><h4 class="stepper__title">${title}<span class="visually-hidden">${stepStateLabel(
      item.state,
    )}</span></h4>${descriptionHtml}</div>${connector}</li>`
}

// Renders a progress indicator for sequential multi-step tasks.
let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let total = props.steps->Array.length
  let items =
    props.steps->Array.mapWithIndex((item, index) => renderItem(item, index, total))->Array.join("")
  let attributes = Core.serializeAttributes(props.attributes)

  `<nav${id} class="${Core.escapeAttribute(
      stepperClass(props),
    )}" aria-label="${Core.escapeAttribute(
      props.ariaLabel,
    )}"${attributes}><ol class="stepper__list" role="list">${items}</ol></nav>`
}
