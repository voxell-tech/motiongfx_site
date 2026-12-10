// MotionGfx's logo: assets/images/logo.svg, or logo-light.svg on the
// light theme. The motiongfx repo's assets/logo/logo.py draws them. On
// hover it glows, in colours that keep changing, and only around the
// pointer: all CSS, in assets/styles/logo.css.
//
// `track`: follow the pointer. A grid of invisible cells over the logo
// tells the CSS which one is hovered (`:has(i:hover)`), and the glow
// moves there. Off, the whole logo glows (for small logos, like the
// nav's).

#let cells = 10

#let logo(track: true, class: "") = html.elem(
  "span",
  attrs: (
    class: "mgfx-logo" + if track { " mgfx-logo-track" } else { "" } + if class != "" { " " + class } else { "" },
    role: "img",
    aria-label: "MotionGfx",
  ),
  {
    html.elem("span", attrs: (class: "mgfx-logo-glow", aria-hidden: "true"), html.elem(
      "span",
      attrs: (class: "mgfx-logo-ink"),
    ))
    html.elem("span", attrs: (class: "mgfx-logo-mark", aria-hidden: "true"))
    if track {
      html.elem("span", attrs: (class: "mgfx-logo-cells", aria-hidden: "true"), {
        for _ in range(cells * cells) { html.elem("i") }
      })
    }
  },
)
