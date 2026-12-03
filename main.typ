#import "@preview/ctyp:0.3.0": ctyp
#import "@preview/hydra:0.6.2": hydra
#import "@preview/equate:0.3.2": equate
#import "@preview/itemize:0.2.0" as el
#import "@preview/i-figured:0.2.4"
#import "prelude.typ": *

#let (ctypset, cjk) = ctyp(
  fontset-cjk: "fandol",
  font-cjk-map: (
    strong: (cjk: "hei:bold", latin: "serif"),
  ),
  font-latin: (
    serif: "TeX Gyre Pagella",
    sans: "Noto Sans",
  ),
  heading-numbering: (
    (
      format: "第一章  ",
      align: center,
    ),
    "1.1",
  ),
)
#show: ctypset

#set enum(numbering: "1)")
#show: el.default-enum-list

#show heading: i-figured.reset-counters
#show figure: i-figured.show-figure.with(level: 2)

#set page(
  paper: "iso-b5",
  numbering: "1",
  header: context {
  set text(0.8em)
  hydra(1) + h(1fr) + hydra(2) + line(length: 100%, stroke: 0.25pt)
})

#set text(lang: "zh", size: 10.5pt, spacing: 0.25em)
#set par(
  first-line-indent: 0em,
  leading: 0.7em,
  spacing: 1.5em,
)

#set-inherited-levels(1)
#set-leading-zero(true)
#show: show-theorion
#show: show-example
#show: show-exercise

#show: equate.with(breakable: true)
#show math.equation: set text(font: (
  "TeX Gyre Pagella Math",
  "Noto Serif",
))

#show heading.where(level: 1): it => pagebreak(weak: true) + text(size: 1.25em, it)
#show heading.where(level: 2): it => v(0.5em) + text(size: 1.1em, it)
#show heading.where(level: 3): it => v(0.5em) + block(stroke: (bottom: 0.5pt), inset: (bottom: 5pt), text(size: 0.95em, it))

#show: show-parts
#outline(target: parts-and-headings)

#part[线性结构]
#include "./chapters/ch1.typ"
#include "./chapters/ch2.typ"
#include "./chapters/ch3.typ"

#part[多线性代数]
#include "./chapters/ch4.typ"
#include "./chapters/ch5.typ"
#include "./chapters/ch6.typ"
#include "./chapters/ch7.typ"
#include "./chapters/ch8.typ"
