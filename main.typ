#import "@preview/ctyp:0.3.0": ctyp
#import "@preview/hydra:0.6.2": hydra
#import "@preview/i-figured:0.2.4"
#import "prelude.typ": *

#let (ctypset, cjk) = ctyp(
  fontset-cjk: "source",
  font-cjk-map: (
    strong: (cjk: "hei:bold", latin: "sans"),
  ),
  font-latin: (
    serif: "TeX Gyre Pagella",
    sans: "Cabin",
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

#show heading: i-figured.reset-counters
#show figure: i-figured.show-figure.with(level: 2)

#set page(numbering: "1", header: context {
  set text(0.8em)
  hydra(1) + h(1fr) + hydra(2) + line(length: 100%, stroke: 0.5pt)
})

#set text(lang: "zh", size: 12pt, spacing: 0.25em)
#set par(
  first-line-indent: 0em,
  leading: 0.8em,
  spacing: 1.5em,
)

#set-inherited-levels(1)
#set-leading-zero(true)
#show: show-theorion
#show: show-example

#show math.equation: set text(font: (
  "TeX Gyre Pagella Math",
  "FandolSong",
))

#include "./parts/part1.typ"
