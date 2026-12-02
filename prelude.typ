#import "@preview/theorion:0.5.0": *
#import cosmos.rainbow: *
#import "@preview/cetz:0.4.2" as cetz
#import "@preview/fletcher:0.5.8": diagram, edge, node

#import "shorthand.typ": *

#let show-ref(it) = {
  show ref: it => {
    let els = query(it.target)
    if els.len() == 0 {
      return text(fill: red, "<未找到引用" + str(it.target) + ">")
    }
    let el = els.first()
    if el.func() == heading and el.numbering != none {
      let nums = counter(heading).at(el.location())
      if el.level == 1 and nums.len() > 0 {
        return link(el.location(), [第#nums.first()章])
      }
      if el.level == 2 and nums.len() >= 2 {
        return link(el.location(), [第#nums.at(0).#nums.at(1)节])
      }
    }
    it
  }
  it
}

// Drawing utilities

#let arrowline(..args, color: black, label: none, anchor: none) = {
  cetz.draw.set-style(
    mark: (end: (symbol: ")>", fill: color, stroke: (dash: "solid", color: color))),
    stroke: color,
    content: (frame: "rect", stroke: none, padding: .1),
  )
  cetz.draw.line(..args, name: "_line")
  if label != none {
    cetz.draw.content("_line.end", label, anchor: anchor)
  }
  cetz.draw.set-style(
    mark: (end: none),
  )
}

#let canvas(it, ..args, scale: 100%) = figure(cetz.canvas(it, length: 0.6cm * scale), ..args)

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

// Part Heading

// author: tinger

#let part(it) = context {
  set page(header: none)
  figure(
    kind: "part",
    // same as heading
    numbering: "一",
    // this cannot use auto to translate this automatically as headings can, auto also means something different for figures
    supplement: "Part",
    // empty caption required to be included in outline
    caption: [],
    it
  )
}

#let show-parts(it) = {
  // emulate element function by creating show rule
  show figure.where(kind: "part"): it => {
    pagebreak(weak: true)
    v(30%)
    align(
      center,
      text(2.5em)[*第#it.counter.display("一")部分*\ #it.body],
    )
    pagebreak(weak: true)
  }

  // no access to element in outline(indent: it => ...), so we must do indentation in here instead of outline
  show outline.entry: it => {
    if it.element.func() == figure {
      // we're configuring part printing here, effectively recreating the default show impl with slight tweaks
      let res = link(
        it.element.location(),
        // we must recreate part of the show rule from above once again
        if it.element.numbering != none {
          numbering("第一部分", ..it.element.counter.at(it.element.location()))
        }
          + sym.space.quad
          + it.element.body,
      )

      if it.fill != none {
        res += [ ] + box(width: 1fr, it.fill) + [ ]
      } else {
        res += h(1fr)
      }

      res += link(it.element.location(), it.page())
      v(1em) + strong(res)
    } else {
      // we're doing indenting here
      h(1em * it.level) + it
      v(-1.4em)
    }
  }
  it
}

// new target selector for default outline
#let parts-and-headings = figure.where(kind: "part", outlined: true).or(heading.where(outlined: true))

// Misc

#let hard-exercise(level: 1, ..args) = exercise(title: "★" * level, ..args)

#let exercise-section = heading([习题], level: 3, numbering: none, outlined: false)

#let supp-exercise-section = context {
  counter(heading).step(level: 2)
  heading([补充习题], level: 2, numbering: none)
}
