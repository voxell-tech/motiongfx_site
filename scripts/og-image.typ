// Social preview card (Open Graph / Twitter), 1200x630 at 1pt = 1px:
// what Discord, X and others show for a link to the site.
// Regenerate after editing:
//   typst compile --root . --ppi 72 scripts/og-image.typ assets/images/og.png
// then bump `og-image`'s `v` in project.typ, so caches fetch it again.
//
// MotionGfx's logo and name on the left; on the right, a frame of
// Orygami's turbofan assembling (a MotionGfx timeline, drawn at twice
// the pixels: scripts/og/turbofan.jpg), fading into the page.

// The frame is drawn in Orygami's monokai_vox theme, and the page takes
// its background (base0), so the frame fades into it without a seam.
#let bg = rgb("#09090a")
#set page(width: 1200pt, height: 630pt, margin: 0pt, fill: bg)
#set text(font: "Helvetica Neue", fill: rgb("#fcfcfa"))

#let accent = rgb("#78dce8")
#let muted = rgb("#939293")

// The frame, filling the right, faded into the page on its left.
#place(top + right, image("og/turbofan.jpg", height: 630pt))
#place(top + left, dx: 480pt, rect(
  width: 300pt,
  height: 630pt,
  fill: gradient.linear(bg, bg.transparentize(100%)),
))
#place(top + left, rect(width: 482pt, height: 630pt, fill: bg))

#place(top + left, dx: 72pt, dy: 76pt, stack(
  dir: ttb,
  image("../assets/images/logo.svg", height: 84pt),
  44pt,
  text(size: 100pt, weight: "bold", tracking: -3pt)[Motion#text(fill: accent)[Gfx]],
  40pt,
  text(size: 31pt, fill: rgb("#c1c0c0"))[Motion graphics in plain Rust,],
  16pt,
  text(size: 31pt, fill: rgb("#c1c0c0"))[on any renderer.],
  34pt,
  text(size: 23pt, fill: accent)[Free and open-source forever · Rust],
))

#place(bottom + left, dx: 72pt, dy: -48pt)[
  #text(size: 22pt, fill: muted)[motiongfx.voxell.dev]
]
