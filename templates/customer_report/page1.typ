#let data = json("/typst_data.json")

= Executive Summary

This report provides an overview of the security posture for *#data.customer_name* for the period ending *#data.report_date*.

== Key Metrics

#grid(
  columns: (1fr, 1fr),
  gutter: 20pt,
  rect(width: 100%, fill: luma(240), inset: 10pt, radius: 5pt)[
    #align(center)[
      *Total Threats Blocked* \
      #text(size: 20pt, weight: "bold")[#data.summary.total_threats]
    ]
  ],
  rect(width: 100%, fill: luma(240), inset: 10pt, radius: 5pt)[
    #align(center)[
      *Active Incidents* \
      #text(size: 20pt, weight: "bold", fill: red)[#data.summary.active_incidents]
    ]
  ],
)

#v(1cm)

== Threat Landscape
The following chart illustrates the trend of blocked threats over the last few months.

#align(center)[
  #image("assets/threats_chart.svg", width: 80%)
]
