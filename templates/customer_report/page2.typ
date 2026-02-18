#let data = json("/typst_data.json")
#let accent-color = rgb("#007BFF")

= Detailed Incident Analysis

== Attack Vector Distribution
#align(center)[
  #image("assets/vectors_chart.svg", width: 100%)
]

#v(1cm)

== Critical Incidents Register
#table(
  columns: (auto, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 1pt + black) } else { (bottom: 0.5pt + gray.lighten(40%)) },
  inset: 12pt,
  table.header(text(size: 10pt, weight: "bold")[ID], text(size: 10pt, weight: "bold")[Description]),
  ..data
    .incidents
    .map(inc => (
      text(weight: "bold", size: 10pt)[#inc.id],
      text(size: 10pt)[#inc.description],
    ))
    .flatten(),
)
