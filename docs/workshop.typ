#import "../class/lib/bk.typ/template.typ": doc, cover
#show: doc.with(
  department: [Department of Computer Science],
  course: [Distributed System],
)
#cover(
  [Nodes and Agents:\ Extending the Minecraft World to Serve By Demand],
  authors: [
Le Cong Minh Khang,
Le Nguyen Gia Bao,
Le Anh Quan
  ],
  instructor: [Dr. Thoai Nam],
)
#pagebreak()
#pagebreak()
#set par(justify: false)
= #text(size: 12pt)[Nodes and agents: extending the Minecraft world to serve by demand]
#[
#set list(marker: none, body-indent: 0pt)
 - Le Cong Minh KHANG #footnote[Ho Chi Minh University of Technology, {lecongminh.khang|bao.le108101}\@hcmut.edu.vn] <ttkb-hcmut>
 - Le Nguyen Gia BAO @ttkb-hcmut
 - Le Anh QUAN #footnote[Ho Chi Minh University of Technology, {}]
]
We will describe a system that we've designed and internally implemented at
TTKB-HCMUT to accommodate this need. The system, which we affectionately
call "minecluster", is a Distributed Elixir @distex application wrapped in
a platform layer so that it is not only a robust distributed system but is
also tightly, portably wrapped in a single Windows executable.

#include "requirements.typ"
== Background: automatic host transfer
#include "background.typ"
== Motivating example
#include "example.typ"
== Contributions
#include "contribution.typ"
== Overview
== Vocabulary
== The c-tree
== Putting it all together: transferrence
== Synchronization: pushing FB to its limit
== Coupled subsystem
#include "gui.typ"
== Portability
#include "portability.typ"
== Discussion
#import "prgm-top.typ"
== Top-level development #footnote(prgm-top.note)
#prgm-top.content
== Windows development
== Related works
#include "related-works.typ"
== Acknowledgement
#bibliography("works.yml")
