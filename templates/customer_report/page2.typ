#let data = json("/typst_data.json")

= Detailed Analysis

== Attack Vector Distribution
Analysis of the attack vectors observed this month:

#align(center)[
  #image("assets/vectors_chart.svg", width: 80%)
]

#v(1cm)

== Top Incidents

#table(
  columns: (auto, 1fr, auto),
  inset: 10pt,
  table.header([*ID*], [*Description*], [*Severity*]),
  ..data
    .incidents
    .map(inc => (
      inc.id,
      inc.description,
      if inc.severity == "High" { text(fill: red)[High] } else { text(fill: orange)[Medium] },
    ))
    .flatten(),
)

#v(2fr)

#line(length: 100%)
#align(center)[
  _Confidential - For Internal Use Only_
]
