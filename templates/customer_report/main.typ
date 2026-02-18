#let data = json("/typst_data.json")

// --- Design System ---
#let primary-color = rgb("#222222")
#let accent-color = rgb("#007BFF")
#let tlp-color = rgb("#FFC000") // Amber
#let tlp-text-color = black

#set page(
  paper: "a4",
  margin: 0cm,
)
// Use Roboto, a clean corporate sans-serif
#set text(font: "Roboto", fill: primary-color, size: 10pt)

// --- Cover Page ---
#rect(width: 100%, height: 100%, fill: primary-color)[

  // Background Pattern
  #place(bottom + left, circle(radius: 12cm, fill: accent-color.transparentize(90%)))

  // Content
  #place(horizon + center)[
    #align(center)[
      #text(size: 14pt, weight: "bold", fill: accent-color, tracking: 2pt)[CYBERSECURITY ANALYTICS]
      #v(0.5cm)
      #text(size: 36pt, weight: "black", fill: white)[MONTHLY REPORT]
      #v(0.5cm)
      #rect(width: 2cm, height: 2pt, fill: accent-color) // Small divider
      #v(2cm)

      #text(size: 18pt, fill: white, weight: "bold")[#data.customer_name] \
      #v(0.5cm)
      #text(size: 12pt, fill: gray)[#data.report_date]
    ]
  ]

]

#pagebreak()

// --- Content Settings ---
#set page(
  margin: (top: 3.5cm, bottom: 2.5cm, x: 2cm),
  header: [
    #v(0.8cm)
    #grid(
      columns: (1fr, auto),
      align(bottom + left)[#text(weight: "bold", size: 10pt, fill: gray)[#data.customer_name]],
      align(bottom + right)[#text(fill: gray, size: 10pt)[#data.report_date]],
    )
    #line(length: 100%, stroke: 0.5pt + gray.lighten(50%))
  ],
  footer: [
    #align(center)[
      #counter(page).display()
    ]
  ],
)

#counter(page).update(1)

// --- Heading Style with Divider ---
#show heading: it => [
  #v(0.5cm)
  #text(fill: primary-color, weight: "bold", size: 16pt, it.body)
  #v(0.1cm)
  #rect(width: 1cm, height: 2pt, fill: accent-color) // The clean little divider
  #v(0.5cm)
]

#include "page1.typ"
#pagebreak()
#include "page2.typ"
