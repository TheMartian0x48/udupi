module Type = {
  type t =
    | Info
    | Success
    | Warning
    | Error

  let toString = type_ =>
    switch type_ {
    | Info => "info"
    | Success => "success"
    | Warning => "warning"
    | Error => "error"
    }

  let toClass = type_ => `toast--${toString(type_)}`

  // Icon names match the ones Alert.res uses for the same severities, so the
  // two components read consistently wherever they appear together.
  let toIconName = type_ =>
    switch type_ {
    | Info => "info"
    | Success => "check-circle"
    | Warning => "warning"
    | Error => "x-circle"
    }
}

module Position = {
  type t =
    | TopLeft
    | TopCenter
    | TopRight
    | BottomLeft
    | BottomCenter
    | BottomRight

  let toString = position =>
    switch position {
    | TopLeft => "top-left"
    | TopCenter => "top-center"
    | TopRight => "top-right"
    | BottomLeft => "bottom-left"
    | BottomCenter => "bottom-center"
    | BottomRight => "bottom-right"
    }
}

type radius =
  | Default
  | NoRadius

let radiusToClass = radius =>
  switch radius {
  | Default => ""
  | NoRadius => "toast--radius-none"
  }

let typeIcon = type_ =>
  Icon.render(Icon.make(~name=Type.toIconName(type_), ~weight=Icon.Weight.Fill))
let closeIcon = () => Icon.render(Icon.make(~name="x", ~weight=Icon.Weight.Bold))

// Urgent types use the assertive "alert" role; the rest use the polite
// "status" role, matching how screen readers interrupt (or don't) — same
// convention as Alert.res's ariaRole.
let ariaRole = type_ =>
  switch type_ {
  | Type.Error | Type.Warning => "alert"
  | Type.Success | Type.Info => "status"
  }

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  type_: Type.t,
  title?: string,
  message?: string,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~radius=Default,
  ~type_=Type.Info,
  ~title=?,
  ~message=?,
): props => {
  ?id,
  ?className,
  attributes,
  radius,
  type_,
  ?title,
  ?message,
}

let toastClass = (props: props): string => {
  let classes = ["toast", radiusToClass(props.radius), Type.toClass(props.type_)]
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// A static, self-dismissing toast — render inline where no Stimulus
// controller is mounted. For a dynamic, JS-driven toast host, use
// Toast.Container instead.
let render = (props: props): string => {
  let id = switch props.id {
  | Some(value) => ` id="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let titleHtml = switch props.title {
  | Some(value) => `<div class="toast__title">${Core.escapeAttribute(value)}</div>`
  | None => ""
  }
  let message = switch props.message {
  | Some(value) => Core.escapeAttribute(value)
  | None => ""
  }
  let attributes = Core.serializeAttributes(props.attributes)

  `<div${id} class="${Core.escapeAttribute(toastClass(props))}" role="${ariaRole(
      props.type_,
    )}" aria-atomic="true"${attributes}><div class="toast__icon">${typeIcon(
      props.type_,
    )}</div><div class="toast__content">${titleHtml}<div class="toast__message">${message}</div></div><button type="button" class="toast__close" onclick="this.closest('.toast').remove()" aria-label="Close notification">${closeIcon()}</button></div>`
}

module Container = {
  type props = {
    id?: string,
    className?: string,
    attributes: dict<string>,
    radius: radius,
    position: Position.t,
  }

  let make = (
    ~id=?,
    ~className=?,
    ~attributes=Dict.make(),
    ~radius=Default,
    ~position=Position.BottomRight,
  ): props => {
    ?id,
    ?className,
    attributes,
    radius,
    position,
  }

  let containerId = (props: props): string =>
    switch props.id {
    | Some(value) => value
    | None => `toast-container-${Position.toString(props.position)}`
    }

  let containerClass = (props: props): string => {
    let classes = ["toast-container", `toast-container--${Position.toString(props.position)}`]
    let classes = switch props.className {
    | Some(value) => Array.concat(classes, [value])
    | None => classes
    }
    classes->Array.filter(value => value != "")->Array.join(" ")
  }

  // Renders the dynamic toast host driven by the "udupi-toast" Stimulus
  // controller (see src/controllers/ToastController.mjs) and
  // `window.showToast(...)`.
  let render = (props: props): string => {
    let id = containerId(props)
    let position = Position.toString(props.position)
    let icons =
      [Type.Success, Type.Warning, Type.Error, Type.Info]
      ->Array.map(type_ =>
        `<span data-udupi-toast-icon="${Type.toString(type_)}" hidden>${typeIcon(type_)}</span>`
      )
      ->Array.join("")
    let toastInnerClass = switch props.radius {
    | Default => "toast"
    | NoRadius => "toast toast--radius-none"
    }
    let attributes = Core.serializeAttributes(props.attributes)

    `<div id="${Core.escapeAttribute(id)}" class="${Core.escapeAttribute(
        containerClass(props),
      )}" aria-live="polite" aria-atomic="true" data-controller="udupi-toast" data-udupi-toast-position-value="${position}"${attributes}><template data-udupi-toast-target="template"><div class="${toastInnerClass}" role="status" aria-atomic="true" tabindex="0"><div class="toast__icon">${icons}</div><div class="toast__content"><div class="toast__title" data-udupi-toast-part="title"></div><div class="toast__message" data-udupi-toast-part="message"></div></div><button type="button" class="toast__close" aria-label="Close notification" data-action="click->udupi-toast#dismiss">${closeIcon()}</button></div></template></div>`
  }
}
