let escapeAttribute = value =>
  value
  ->String.replaceAll("&", "&amp;")
  ->String.replaceAll("<", "&lt;")
  ->String.replaceAll(">", "&gt;")
  ->String.replaceAll("\"", "&quot;")
  ->String.replaceAll("'", "&#39;")

let isValidAttributeName = name => {
  let pattern = /^[A-Za-z_:][A-Za-z0-9:._-]*$/
  pattern->RegExp.test(name)
}

let isReservedAttributeName = name =>
  switch name->String.toLowerCase {
  | "id" | "class" | "type" | "disabled" | "autofocus" => true
  | _ => false
  }

// Module-level counter, so components whose markup is wired together by id
// (e.g. aria-controls / aria-activedescendant pairs) get a stable id even
// when the caller doesn't pass one. Not suitable for SSR across requests —
// fine here since this library renders once per process/page.
let uidCounter = ref(0)

let uniqueId = (id, prefix) =>
  switch id {
  | Some(value) => value
  | None => {
      uidCounter := uidCounter.contents + 1
      `${prefix}-${Int.toString(uidCounter.contents)}`
    }
  }

let serializeAttributes = attributes =>
  attributes
  ->Dict.toArray
  ->Array.filterMap(((name, value)) =>
    if isValidAttributeName(name) && !isReservedAttributeName(name) {
      Some(` ${name}="${escapeAttribute(value)}"`)
    } else {
      None
    }
  )
  ->Array.join("")
