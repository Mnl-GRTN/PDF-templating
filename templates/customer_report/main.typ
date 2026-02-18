#let data = json("/typst_data.json")

#set page(paper: "a4", margin: 2cm)
#set text(font: "Linux Libertine", size: 12pt)

// Global Title
#align(center)[
  #text(size: 24pt, weight: "bold")[Monthly Security Report] \
  #text(size: 14pt)[For: #data.customer_name] \
  #text(size: 12pt)[Date: #data.report_date]
]

#v(2cm)

// Include Page 1
#include "page1.typ"

#pagebreak()

// Include Page 2
#include "page2.typ"
