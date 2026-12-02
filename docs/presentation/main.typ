#import "template/theme.typ": *
#import "@preview/cetz:0.5.2"
#import "@preview/fletcher:0.5.8"
#let hcmut = [HCMUT]
#let HCMUT = [HCMUT]

#show: ens-rennes-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Distributed Computing Project],
    subtitle: [`minecluster`: a peer-to-peer Minecraft server protocol with\
    automatic host transfer],
    mini-title: [Distributed Computing Project - `minecluster`],
    authors: [
      Le Cong Minh Khang -- 2252295\
      Le Nguyen Gia Bao -- 2210216\

      Mr. Thoai Nam -- lecturer and advisor
    ],
    mini-authors: [Ho Chi Minh University of Technology],
    date: align(left)[#datetime.today().display()],
  ),
  section-style: "named subsection",
  department: "info",
  display-dpt: false,
  named-index: true
)

#title-slide()

= Problem
==
#slide(title: [Server hosting])[
  - *Minecraft* is a videogame that allows players to play single player or on a dedicated hosting server. // started from a server executable on the same machine or on a dedicated server
  + Literature review: // Existing solutions:
    - Hosting on an external hosting service aka. SaaS
    - Hosting locally on your own hardware and sharing your IP or use an IP forwarding services like a HTTP domain, VPNs like Hamachi, Tailscale, mods like E4MC, Essentials
  + Problem:
    - External hosting services are always online, convenient, but often costly, lacking in performance, ping, hosting configurations
    - Hosting locally is free and has more control over the files and performance but it is not online 24/7 for anyone in the group to join any time unless you have a dedicated server to host on
]

= Proposal
==
#slide(title: [Peer hosted with a central File hosting])[
  + Thesis
    - A hybrid peer-to-peer solution, a combination of multiple hosting approaches, a balance between convenience and control, is practical!
  + The idea
    - Anyone in the group of people can start as a server, become the Host for themself and anyone else to connect to
    - The next person to host will then be able to continue off where the last host left off, hosting the most up to date version of the server.
    - The Host will upload the latest snapshot of the server to some Central file storage periodically and when the host goes off-line.
  + Implementation
    // - There will be 2 important roles in the system: the Host, and the Central
    - Use Firebase Hosting as the Central, a free file-server.
    - Use Elixir for distributed programming, with protocol-less RPC, state management through "agents", etc.
    /*
  + Explanation:
    - The external server's (the Central) responsibility shifts from being a running server to a file hosting server, eliminating concerns with the performance demands of running a Minecraft server, and only worry about periodic file transfer operations
    - Connection to the host's server will still be established via some VPN service like Tailscale
    */
]
