{ pkgs ? import <nixpkgs> {}, }:

let packages = with pkgs; [ python313Packages.grpcio-tools ]; in

pkgs.mkShell { inherit packages; }
