{ pkgs ? import <nixpkgs> {}, }:

let packages = []; in

pkgs.mkShell { inherit packages; }