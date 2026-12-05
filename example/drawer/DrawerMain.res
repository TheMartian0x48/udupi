type element

@scope("document") @val external getElementById: string => option<element> = "getElementById"
@set external setInnerHTML: (element, string) => unit = "innerHTML"

module Stimulus = {
  type application
  @module("@hotwired/stimulus") @scope("Application") external start: unit => application = "start"
  @send external register: (application, string, 'controller) => unit = "register"
}

@module("../../src/controllers/DrawerController.mjs")
external drawerController: 'controller = "default"

let application = Stimulus.start()
application->Stimulus.register("udupi-drawer", drawerController)

let render = (id, markup) =>
  switch getElementById(id) {
  | Some(element) => setInnerHTML(element, markup)
  | None => ()
  }

let openButton = (id, label) =>
  Udupi.Button.make(
    ~children=label,
    ~variant=Udupi.Button.Secondary,
    ~shape=Udupi.Shape.Outline,
    ~attributes=Dict.fromArray([
      ("onclick", `window.dispatchEvent(new CustomEvent('drawer:open', {detail: '${id}'}))`),
    ]),
  )

let rightDrawer = Udupi.Drawer.render(
  Udupi.Drawer.make(
    ~id="right-drawer",
    ~title="Right drawer (default 25%)",
    ~description="Slides in from the right, covering the default 25% of viewport width.",
  ),
  "<p>This drawer uses the default size.</p>",
)

let bottomDrawer = Udupi.Drawer.render(
  Udupi.Drawer.make(
    ~id="bottom-drawer",
    ~title="Bottom drawer (50%)",
    ~description="Slides up from the bottom, covering 50% of viewport height.",
    ~position=Udupi.Drawer.Bottom,
    ~sizePercent=50,
  ),
  "<p>This drawer uses a custom sizePercent of 50.</p>",
)

let leftDrawer = Udupi.Drawer.render(
  Udupi.Drawer.make(
    ~id="left-drawer",
    ~title="Left drawer (40%)",
    ~position=Udupi.Drawer.Left,
    ~sizePercent=40,
  ),
  "<p>This drawer slides in from the left.</p>",
)

let customCloseDrawer = (id, position, label) =>
  Udupi.Drawer.render(
    Udupi.Drawer.make(
      ~id,
      ~title=`Custom close button (${label})`,
      ~description="Overrides the default close button via ~closeButtonProps.",
      ~position,
      ~closeButtonProps=Udupi.Button.make(
        ~children="Done",
        ~className="drawer__close",
        ~attributes=Dict.fromArray([
          ("data-action", "click->udupi-drawer#close"),
          ("aria-label", "Close drawer"),
        ]),
        ~variant=Udupi.Button.Primary,
      ),
    ),
    "<p>This drawer renders a custom \"Done\" close button instead of the default icon button.</p>",
  )

let customCloseDrawers = [
  ("custom-close-top", Udupi.Drawer.Top, "top"),
  ("custom-close-bottom", Udupi.Drawer.Bottom, "bottom"),
  ("custom-close-left", Udupi.Drawer.Left, "left"),
  ("custom-close-right", Udupi.Drawer.Right, "right"),
]

render(
  "source-link",
  Udupi.Link.render(Udupi.Link.make(~children="API", ~href="#api", ~shape=Udupi.Shape.Text)),
)

render(
  "hero-drawer",
  Udupi.Button.render(openButton("right-drawer", "Open right drawer")) ++ rightDrawer,
)

render(
  "size-drawers",
  Udupi.Button.render(openButton("bottom-drawer", "Open bottom (50%)")) ++
  Udupi.Button.render(openButton("left-drawer", "Open left (40%)")) ++
  bottomDrawer ++
  leftDrawer,
)

render(
  "custom-close-drawers",
  customCloseDrawers
  ->Array.map(((id, position, label)) =>
    Udupi.Button.render(openButton(id, `Open ${label}`)) ++ customCloseDrawer(id, position, label)
  )
  ->Array.join(""),
)
