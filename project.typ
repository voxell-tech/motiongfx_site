#import "@tola/address:0.0.0": url-of-asset
#import "/components/logo.typ": logo

// What the shared site kit (shared/site/) needs to know about
// MotionGfx. The site's title, description, and origin live in
// tola.toml's [site].
#let project = (
  repo: "https://github.com/voxell-tech/motiongfx",
  // The nav's top-left: MotionGfx's logo, glowing all over on hover.
  brand: logo(track: false, class: "mgfx-logo-nav"),
  // SPDX identifier, for the home page's schema.org data.
  license: "MIT",
  // MotionGfx's own OpenCollective project, not the umbrella Voxell
  // page: donations here go specifically toward this project.
  donate: "https://opencollective.com/voxell/projects/motiongfx",
  // Social preview card, 1200x630 (assets/images/og.png, made from
  // scripts/og-image.typ). Bump `v` whenever the image changes:
  // Discord, X, and others cache preview images by URL, so the same
  // URL keeps showing the old card.
  og-image: "/images/og.png?v=6",
  og-image-alt: "MotionGfx: motion graphics in plain Rust, on any renderer. Its logo beside a rippling field of glowing cubes.",
  // An embed's side on Discord, and a phone's browser bar.
  theme-color: "#78dce8",
  // The docs sidebar, in reading order: what previous/next walk.
  chapters: (
    (
      title: "Choose a Backend",
      items: (
        (title: "Overview", href: "/docs/"),
        (title: "Bevy MotionGfx", href: "/docs/bevy/"),
      ),
    ),
    (
      title: "Concepts",
      items: (
        (title: "Actions", href: "/docs/concepts/actions/"),
        (title: "Ordering", href: "/docs/concepts/ordering/"),
        (title: "Timeline", href: "/docs/concepts/timeline/"),
      ),
    ),
    (
      title: "Advanced",
      items: (
        (title: "Building a Backend", href: "/docs/advanced/"),
      ),
    ),
  ),
  // Loaded on every page, after the kit's own scripts.
  scripts: (),
  // The demos import the wasm glue as `/wasm/js_motiongfx.mjs`; the
  // import map sends that to its hashed address, and the meta tag
  // gives mgfx-demo.js the wasm's. Both names stay the same from build
  // to build, so without the hashes a browser could pair a new glue
  // with an old cached wasm right after a deploy.
  head: {
    html.script(
      json.encode(
        (
          imports: (
            "/wasm/js_motiongfx.mjs": url-of-asset("/wasm/js_motiongfx.mjs"),
          ),
        ),
        pretty: false,
      ),
      type: "importmap",
    )
    html.meta(
      name: "mgfx-wasm",
      content: url-of-asset("/wasm/js_motiongfx_bg.wasm"),
    )
    // The kit links /favicon.ico. Browsers that can, use the SVG
    // instead, which follows their light or dark mode. The motiongfx
    // repo's assets/logo/logo.py draws them and the home screen's.
    html.link(rel: "icon", type: "image/svg+xml", href: url-of-asset("/favicon.svg"))
    // `html.link` takes only the standard `rel`s, so a plain element.
    html.elem("link", attrs: (rel: "apple-touch-icon", href: url-of-asset("/apple-touch-icon.png")))
  },
)

// The Kit newsletter form, shared with Moxie's news.
#let newsletter-form = "9965001"
