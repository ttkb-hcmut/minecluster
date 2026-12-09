#import "../lib/bk.typ/template.typ": *

#show: doc.with(
  department: [Department of Computer Science and Engineering],
  course: [Distributed Systems]
)
#set page(columns: 1)
#cover(
  [Distributed Systems Lab 2:\ protocol code generation],
  instructor: [Đỗ Quang Hào],
  version: "v1.0",
  department: [Department of Computer Science and Engineering],
	authors: [Lê Công Minh Khang, Lê Nguyễn Gia Bảo, Lê Anh Duy]
)
#pagebreak()
#set page(margin: (x: 5cm, y: 5cm))
#set heading(numbering: "I.1.")
= Starting point

This section outlines the particular setups we did the lab assignment on:
 - Lê Công Minh Khang (acomputer): Ubuntu 24.04.1 lts, running on a Windows 10 laptop via WSL
 - Lê Nguyễn Gia Bảo (idea): Fedora 41, NixOS 26.05, both as daily drivers
 - Lê Anh Duy: Ubuntu 25.04, running on a Windows 10 laptop via WSL

= Methodology

We followed lab notes available to us on the LMS as best we could, with a few tweaks for our specific circumstances. Our current methodology is as follows:
 - A server runs on one machine (A)
 - Two to three clients run on two to three machines (A, B, C)

These elements of the system are in a network of computers / virtual machines where messages are passed between.

= Implementation

We procede to implement a system based on the methodology above. Client is implemented as `test.py`. Server is implemented as `server.py`. Our network is a Tailscale VPN; as a convenience, Tailscale provides stable name addresses.

== First transformation

For an architecture of clients and a server, we'd like to have two-way communication. This is useful because the server doesn't always serve arbitrary, anonoymous clients, sometimes we want an established, session connection between the client and the server.

For this example, it is a spin on the classical math server example @metaocaml-session. This can be considered an "interpreter server". The clients send monitoring data / telemetry to the server. The server is the central controller unit, where clients are interpreters that act on the server's deferred control. Here, the clients are Python interpreters that use the built-in `exec` hook to evaluate single-line Python programs in runtime. As with any example, it is worth noting that all is purely demonstrative and should not be practiced in production, as this is essentially remote-code execution which comes with a huge set of security flaws.

At clientside, there are two systems at play. One system sends data to the server at an interval (here, every 1 second). One system is receiving a stream of commands and acting on them.

For control commands, we use the `exec` function which is a capability of the current Python interpreter for executing code in runtime. The command is written is written in string / serialized form on the server side, then deferred to the client for execution. The commands are echoed before they are executed à la gnu make, except that the echoing is also prefixed with client name in case your terminal output is associated with multiple concurrent clients à la bash's coproc.

For session, we adapt a heartbeat protocol, where the server keeps track of the list (dictionary) of clients by listening for any activities from client. Every activity will reset the `hp` counter of the client. If the client dies or loses connection, its `hp` counter will get slowly decremented by the server's `killer` thread, and once it's zero the client will be deleted from the list.

Finally, for the two systems to run concurrently, one system is made to run in a separate Python thread.

== Second transformation

Given a protocol architecture with two functionalities. Under specific assumptions, it's possible to unify two functionalities into one flow. Doing this can simplify our protocol. Here, the assumption is that the two functionalities aren't strictly independent.

We implement this unification in the form of gRPC's bidirectional stream.

== Third transformation

Given a sequence of information provision. Some fields take longer to evaluate than others. Also they don't functionally depend on each other.

We can concurrentize them. Split the struct of info into independent fields that are evaluated and pushed concurrently.

= Results

Our system is demonstrated in a video whose file is attached in the archive of this report. Or, the video can be #link("https://github.com/ttkb-hcmut/minecluster/tree/main/class/lab2/lab2-demo.mp4", text(fill: color.blue)[accessed online]).

= Discussion

== Common issues

During development we've encountered various issues, here are a few important ones that we've managed to document:

Issue 1: Shell pipeline always returns 0 even though one part of the pipeline errors (e.g. command not found, syntax error, command failed). Shell pipelines behave differently when called by ```python subprocess.run``` vs. called in actual shell. Cause is unknown. Solution is to manually use bash and set `-o pipefail` to enforce that errors should propagate.

Issue 2: Generated protobuf code imports unavailable code. This shows up during testing when the generated code is shared across multiple Linux distros. Cause is inconsistent gRPC runtime versions. There are many ways to resolve this; either regenerate protobuf code for each platform before run, or using the uv CLI to lock the gRPC library version.

== Other transformations

Future work can investigate the heartbeat system. Currently, the heartbeat is delivered by any activity from the client. What if there's a separate endpoint for heartbeat - decoupling heartbeating from existing endpoints. This would help modularize the system: heartbeating becomes a separate responsibility. However, maybe this coupling is a good thing to begin with.

Future work can investigate improved typechecking for `ReportPart`. Currently, the struct of info that is `ReportPart` is a key-value pair, where the value is in string form, because there are many types for value and polymorphism is not supported in gRPC. The struct of info can have a field denoting its intended data type, then the receiver of the struct of info, as in the server, can interpret the struct, parse the field using the correct converter / validation functions. Also related is checking if a field is null \/ empty-valued.

In the third transformation, it's possible to optimize it further by scheduling the evaluation of these fields in asynchronous style. Indeed, these evaluations by running system commands are IO calls, it's possible to run multiple IO calls at once then, on completion, forward their results to server.

= Related works

For complex communication protocol, it's possible to model the sequence and roles of commications at the programming language level, which is different from gRPC which relies on an external protocol code generator and a protocol domain-specific language (DSL). The language's typechecking system will check if your code confirms to the protocol specification. Specifically, it's possible to use GADTs in functional programming languages like OCaml @ocaml-gadt, Haskell @hs-gadt. In general, GADTs and dependent types for modeling communication protocols can be session types @fstar-session aka. service-oriented programming embedded in a programming language @metaocaml-session.

#bibliography("works.yml")
