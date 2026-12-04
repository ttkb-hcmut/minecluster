#import "../lib/bk.typ/template.typ": *
#show: doc.with(
	department: [Computer Science Department and Engineering],
	course: [Distributed Systems],
)
#set page(columns: 1)
#cover(
	[Distributed Systems Lab 1:\ Kubernetes and Kafka],
	instructor: [Đỗ Quang Hào],
	version: "v1.0",
	department: [Department of Computer Science and Engineering],
	authors: [Lê Công Minh Khang, Lê Nguyễn Gia Bảo, Lê Anh Duy]
)
#pagebreak()
// #set page(margin: (x: 5cm, y: 5cm))
#set heading(numbering: "I.1.")


// uhh we probably dont need intro and prelim for such a simple report
// = Introduction
// In recent years, ...

// == Preliminaries
// To start, ...


= Starting point
This section outlines the particular setups we did the lab assignment on:
 - Lê Công Minh Khang (acomputer): Ubuntu 24.04.1 lts, running on a Windows 10 laptop via WSL
 - Lê Nguyễn Gia Bảo (idea): Fedora 41, NixOS 26.05, both as daily drivers
 - Lê Anh Duy: Ubuntu 25.04, running on a Windows 10 laptop via WSL
= Methodology

We followed lab notes available to us on the LMS as best we could, with a few tweaks for our specific circumstances. Our current methodology is as follows:
 + Disable `SELINUX` and firewalls
 + Setting up hostnames for the machines is handled via Tailscale, as we have already have it set up before hand. It allows you to refer to Tailscale assigned names similarly across the web
 + Configure and install kubernetes and the container runtime 
 + Connect each machine (as node) to the same k8s cluster
 + Apply the system spec to the k8s cluster
 + Each machine
   - Machine A runs consumer
   - Machine B runs producer

// TODO: diagram

= Implementation

Our kafka.yaml is largely based on the provided file on the LMS, with a few minor name tweaks.

Our Python interpreter is managed by the uv CLI, which wraps over Python and venv and PIP and other related tools in a convenient `uv` super-command. For example, `uv run python` maps to `./.venv/bin/python3`.

Our shell environment is backend-ed by Nix shell. The Nix shell has access to Nixpkgs which is a Linux package repository full of popular tools and libraries, including the uv CLI above. Every time the Nix shell is entered, these packages are automatically downloaded and synchronized. We changed the default Nix shell prompt to resemble that of the underlying Linux distro.

To test the connections, we use 2 python files with `confluent_kafka` imported `server.py` and `client.py`.
 - `server.py` is a simple `Producer` sending test messages.
 - `client.py` is a simple `Consumer` that periodically polls for and prints any messages it finds to the terminal.
If everything is setup correctly, the `Consumer` should repeatedly print out `no msg` until the `Producer` sends messages for it to print

= Result

We've screenshot the result of running the system. @pic1 and @pic2 demonstrates that the nodes are properly recognized and pods are set up. @pic3 and @pic4 show that the client and server programs are exchanging messages between the Kafka in our system correctly.

#place(auto, scope: "parent", float: true, [#figure(
  image("pic1.png", width: 13cm),
  caption: [Nodes are working]
)<pic1>]) 

#place(auto, scope: "parent", float: true, [#figure(
  image("pic2.png", width: 19cm),
  caption: [Pods are working]
)<pic2>])

#place(auto, scope: "parent", float: true, [#figure(
  image("pic3_cropped.png", width: 14cm),
  caption: [Server is listening and responding]
)<pic3>])

#place(auto, scope: "parent", float: true, [#figure(
  image("pic4_cropped.png", width: 14cm),
  caption: [Client is sending]
)<pic4>])

= Discussion

== Common issues <common-issues>

During development in Ubuntu and Fedora we've encountered various issues both unsurprising from our side (e.g. disk usage) as well as unexpected (e.g. CoreDNS). Here are a few important ones that we've managed to document:

Issue 1: Didn't disable swap properly on Fedora. Need to disable zram.

Issue 2: Local path provisioner error, cause is related to Issue 4.

Issue 3: Disk pressure. Cause is unclear, probably was total disk usage exceeding 90%. Solution is to modify /var/lib/kubelet/config.yaml to artificially extend the limit. Also, remember that the config file is reset for each `kubeadm {reset|init}` command.

Issue 4: Flickering kubernetes API server / TLS error. Cause is CNI systemd cgroup not enabled, the config might have been edited wrong / with typo, and there's no schema validation system. Solution is to rewrite it properly.

Issue 5: CoreDNS looping, crashing, thus the kafka name service not working. Cause unknown. Solution is to `kubectl rollout restart` the CoreDN pod.

== Alternative setup

Most of the laboratory work has assumed a kubernetes setup on Linux machines like Ubuntu. This report has been mostly conducted in Fedora. However, recent development has led us to provide an alternative setup in NixOS as well. We provide `configuration.nix` and `system-configuration.nix` which implements a full Nix virtual machine @nixos-rebuild_build-vm with a working Kubernetes plus Kafka installation. There are many benefits for using Nix for writing virtual machine, amongst which is reproducibility as a system configuration in Nix is functional, declarative, involving little to no state mutation.

Indeed, a Kubernetes plus Kafka setup in Nix requires less hacking compared to Ubuntu (i.e. not having issues like in @common-issues). However, more structured programming is needed to customize aspects of the system.

= Related works

Indeed, the mandatory "production" way the lab wants us to do (contrast this against the convenient, high-level CLIs like minikube @minikube and k3s @k3s) is involved, but lends itself to much expressiveness so that we cater our system to our needs.

Another distributed system framework is Erlang's @disterl Elixir @distex . The setup process of it is simple as you only need to install Elixir and epmd which is available on windows and linux. Then, connection is as simple as starting up any client with elixir using 1 function with a name, then connect to other started elixir client on the same network by 1 line command/function. Finally communication potocol is barebones yet robust. Call a defined function with passed in data on a different client with :erpc, and utilize Elixir's Agents, tasks, processes to design a network for distributing work, communicating messages, transfer files between the clients.

#bibliography("works.yml")
