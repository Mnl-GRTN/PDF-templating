#let data = json("/typst_data.json")

#set page(paper: "a4", margin: 2cm)
#set text(font: "Linux Libertine", size: 12pt)

#align(center)[
  #text(size: 24pt, weight: "bold")[IT Services Training: #data.course_name]
]

#v(1cm)

#grid(
  columns: (1fr, 1fr),
  align(left)[
    *Student Name:* #data.student_name \
    *Date:* #data.date
  ],
  align(right)[
    *Instructor:* #data.instructor
  ]
)

#line(length: 100%)

= Course Overview

This document certifies that *#data.student_name* has participated in the training session regarding *#data.course_name*.

== Security Operations Center (SOC) Fundamentals

A Security Operations Center (SOC) is a centralized function within an organization employing people, processes, and technology to continuously monitor and improve an organization's security posture while preventing, detecting, analyzing, and responding to cybersecurity incidents.

=== Key Responsibilities generated dynamically:
#for responsibility in data.responsibilities [
  - #responsibility
]

== Core Modules Check

#table(
  columns: (1fr, auto),
  inset: 10pt,
  align: (x, y) => (left, center).at(x),
  table.header(
    [*Module Name*], [*Status*]
  ),
  ..data.modules.map(module => (
    module.name, 
    if module.completed { text(fill: green)[Completed] } else { text(fill: red)[Pending] }
  )).flatten()
)

#v(2cm)
#align(center)[
  _Generated automatically by Python + Typst Renderer_
]
