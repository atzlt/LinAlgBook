#import "@preview/theorion:0.4.1": *
#import cosmos.rainbow: *
#import "@preview/cetz:0.4.2" as cetz

#import "shorthand.typ": *

// Drawing utilities

#let arrowline(..args, color: black, label: none, anchor: none) = {
  cetz.draw.set-style(
    mark: (end: (symbol: ")>", fill: color, stroke: (dash: "solid"))),
    stroke: color,
    content: (frame: "rect", stroke: none, padding: .1)
  )
  cetz.draw.line(..args, name: "_line")
  if label != none {
    cetz.draw.content("_line.end", label, anchor: anchor)
  }
}

#let canvas(it, ..args, scale: 100%) = figure(cetz.canvas(it, length: 28.35pt * scale), ..args)

// Theorion environments
#let render-fn-clouds(
  fill: red,
  prefix: none,
  title: "",
  full-title: auto,
  ..args,
  body,
) = {
  // Main rendering
  let rendered = block(inset: 1em, fill: fill, radius: .4em, width: 100%, ..args)[
    #if full-title != "" {
      strong(full-title) + sym.space
    }
    #body
  ]
  if "html" in dictionary(std) {
    // HTML rendering
    context if target() == "html" {
      html.elem("div", attrs: (
        style: "background: "
          + fill.to-hex()
          + "; border-radius: .4em; padding: 1em; width: 100%; box-sizing: border-box; margin-bottom: .5em;",
      ))[
        #if full-title != "" {
          strong(full-title) + sym.space.nobreak + sym.space.nobreak
        }
        #body
      ]
    } else {
      rendered
    }
  } else {
    rendered
  }
}
#let render-fn-simple(
  prefix: none,
  title: "",
  full-title: auto,
  body,
) = {
  if full-title != "" {
    strong[#full-title.] + sym.space
  }
  body
  parbreak()
}
#let (example-counter, example-box, example, show-example) = make-frame(
  "example",
  theorion-i18n-map.at("example"),
  counter: theorem-counter,
  render: render-fn-clouds.with(fill: olive.lighten(90%)),
)
#let (exercise-counter, exercise-box, exercise, show-exercise) = make-frame(
  "exercise",
  "习题",
  inherited-levels: 2,
  render: render-fn-simple,
)
// Misc

#let exercise-section = heading([习题], level: 3, numbering: none, outlined: false)
