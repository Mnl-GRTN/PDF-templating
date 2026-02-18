#let data = json("/typst_data.json")
#let accent-color = rgb("#007BFF")

= Executive Security Summary
High-level overview of security performance and incident response.

#v(1cm)

// Minimalist KPIs
#grid(
  columns: (1fr, 1fr),
  align(center)[
    #text(size: 42pt, weight: "black", fill: accent-color)[#data.summary.total_threats] \
    #text(size: 9pt, weight: "bold", fill: gray, tracking: 1pt)[THREATS MITIGATED]
  ],
  align(center)[
    #text(size: 42pt, weight: "black", fill: red)[#data.summary.active_incidents] \
    #text(size: 9pt, weight: "bold", fill: gray, tracking: 1pt)[CRITICAL INCIDENTS]
  ],
)

#v(2cm)

= Monthly Threat Landscape
#v(0.2cm)
#image("assets/threats_chart.svg", width: 100%)
