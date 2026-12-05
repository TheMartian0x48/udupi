type radius =
  | Default
  | NoRadius

type props = {
  id?: string,
  className?: string,
  attributes: dict<string>,
  radius: radius,
  name?: string,
  label?: string,
  helpText?: string,
  multiple: bool,
  accept?: string,
  disabled: bool,
  error: bool,
}

let make = (
  ~id=?,
  ~className=?,
  ~attributes=Dict.make(),
  ~radius=Default,
  ~name=?,
  ~label=?,
  ~helpText=?,
  ~multiple=false,
  ~accept=?,
  ~disabled=false,
  ~error=false,
): props => {
  ?id,
  ?className,
  attributes,
  radius,
  ?name,
  ?label,
  ?helpText,
  multiple,
  ?accept,
  disabled,
  error,
}

let dropzoneClass = (props: props): string => {
  let classes = ["dropzone"]
  let classes = switch props.radius {
  | Default => classes
  | NoRadius => Array.concat(classes, ["dropzone--radius-none"])
  }
  let classes = props.error ? Array.concat(classes, ["dropzone--error"]) : classes
  let classes = props.disabled ? Array.concat(classes, ["dropzone--disabled"]) : classes
  let classes = switch props.className {
  | Some(value) => Array.concat(classes, [value])
  | None => classes
  }
  classes->Array.filter(value => value != "")->Array.join(" ")
}

// Renders a file upload area with drag-and-drop support. Backed by the
// "udupi-dropzone" Stimulus controller for drag-and-drop, paste, and file
// selection — see src/controllers/DropzoneController.mjs.
let render = (props: props): string => {
  let dzId = Core.uniqueId(props.id, "dz")
  let inputId = `${dzId}-input`
  let helpTextId = `${dzId}-help`

  let disabledValueAttr = props.disabled ? ` data-udupi-dropzone-disabled-value="true"` : ""
  let nameAttr = switch props.name {
  | Some(value) => ` name="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let multipleAttr = props.multiple ? " multiple" : ""
  let acceptAttr = switch props.accept {
  | Some(value) => ` accept="${Core.escapeAttribute(value)}"`
  | None => ""
  }
  let disabledAttr = props.disabled ? " disabled" : ""
  let ariaDescribedByAttr = switch props.helpText {
  | Some(_) => ` aria-describedby="${Core.escapeAttribute(helpTextId)}"`
  | None => ""
  }

  let textHtml = switch props.label {
  | Some(value) => `<span class="dropzone__label-text">${Core.escapeAttribute(value)}</span>`
  | None => `<span class="dropzone__label-text">Click to upload</span> or drag and drop`
  }

  let helpTextHtml = switch props.helpText {
  | Some(value) =>
    `<p id="${Core.escapeAttribute(helpTextId)}" class="dropzone__help-text">${Core.escapeAttribute(
        value,
      )}</p>`
  | None => ""
  }

  let uploadIcon = Icon.render(Icon.make(~name="cloud-arrow-up"))
  let fileIcon = Icon.render(Icon.make(~name="file-text"))

  let attributes = Core.serializeAttributes(props.attributes)

  `<div id="${Core.escapeAttribute(dzId)}" class="${Core.escapeAttribute(
      dropzoneClass(props),
    )}" data-controller="udupi-dropzone"${disabledValueAttr} data-action="dragover->udupi-dropzone#dragover dragleave->udupi-dropzone#dragleave drop->udupi-dropzone#drop paste->udupi-dropzone#paste"${attributes}><input type="file" id="${Core.escapeAttribute(
      inputId,
    )}" data-udupi-dropzone-target="fileInput" class="dropzone__input visually-hidden"${nameAttr}${multipleAttr}${acceptAttr}${disabledAttr}${ariaDescribedByAttr} data-action="change->udupi-dropzone#change"><label class="dropzone__label" for="${Core.escapeAttribute(
      inputId,
    )}"><div data-udupi-dropzone-target="content" class="dropzone__content"><div class="dropzone__icon-wrapper">${uploadIcon}</div><p class="dropzone__text">${textHtml}</p>${helpTextHtml}</div><div data-udupi-dropzone-target="preview" class="dropzone__preview" hidden><div class="dropzone__icon-wrapper">${fileIcon}</div><div data-udupi-dropzone-target="fileList" class="dropzone__file-list"></div></div></label></div>`
}
