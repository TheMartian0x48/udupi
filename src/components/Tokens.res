module Shape = {
  type t =
    | Solid
    | Soft
    | Outline
    | Text

  let toString = shape =>
    switch shape {
    | Solid => "solid"
    | Soft => "soft"
    | Outline => "outline"
    | Text => "text"
    }
}

module Radius = {
  type t =
    | Default
    | Round
    | Pill
    | None

  let toString = radius =>
    switch radius {
    | Default => "default"
    | Round => "round"
    | Pill => "pill"
    | None => "none"
    }
}

module Size = {
  type t =
    | Default
    | Small
    | Medium
    | Large

  let toString = size =>
    switch size {
    | Default => "default"
    | Small => "sm"
    | Medium => "md"
    | Large => "lg"
    }
}

module Position = {
  type t =
    | Top
    | Bottom
    | Left
    | Right

  let toString = position =>
    switch position {
    | Top => "top"
    | Bottom => "bottom"
    | Left => "left"
    | Right => "right"
    }
}
