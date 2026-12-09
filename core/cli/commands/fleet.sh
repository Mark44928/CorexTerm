#!/data/data/com.termux/files/usr/bin/env bash

import "@/utils/log"
import "@/utils/colors"

# Mark44928's fleet — dependency-free tools for Termux + Linux.
# A read-only catalogue of the family hub. No installs, no side effects.

fleet_main() {
  echo
  box "🐧 Mark44928's Fleet · 20 dependency-free tools"
  echo
  log_info "Termux + Linux · MIT · zero bloat"
  echo
  separator_section "Games & Fun"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "GrubBlasters" "artillery in one HTML file"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "SnakTUI" "terminal Snake (Textual)"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "Solvamath" "math puzzle game (Textual)"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "LinuBirth" "Linus Torvalds birthday countdown + CLI"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "TuxMorph" "living ASCII Tux (reacts to system)"
  echo
  separator_section "Calculators"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "Plusalator" "C++17 calculator REPL"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "Pythonator" "pure-Python calculator REPL"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "CalculaHTML" "single-file calculator PWA"
  echo
  separator_section "System & Tools"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "Plusafetch" "C++23 system fetch (~23 ms)"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "pkg-manager" "fzf Termux package manager"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "NoNameOS" "single-file OS simulation (C++)"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "Weatui" "Open-Meteo weather TUI"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "Passagen" "password generator (CLI + TUI)"
  echo
  separator_section "Media"
  printf "    ${D_CYAN}%-18s${D_NC} %s\n" "M3UonWeb" "M3U/M3U8 + DASH player PWA"
  echo
  separator_section "Themes & Config"
  printf "    ${D_GREEN}%-18s${D_NC} %s\n" "Greenit" "green theme family"
  printf "    ${D_GREEN}%-18s${D_NC} %s\n" "Bluney" "blue theme family"
  printf "    ${D_GREEN}%-18s${D_NC} %s\n" "Yellen" "golden theme family"
  printf "    ${D_GREEN}%-18s${D_NC} %s\n" "FlufflessPrompt" "quiet Oh My Zsh theme"
  printf "    ${D_GREEN}%-18s${D_NC} %s\n" "android12-fastfetch" "fastfetch config + presets"
  echo
  separator_section "Data & Android"
  printf "    ${D_GREEN}%-18s${D_NC} %s\n" "Android9-audios" "217 checksummed sounds"
  printf "    ${D_GREEN}%-18s${D_NC} %s\n" "debloat-android-tv" "rooted TV debloat scripts"
  echo
  log_info "Hub: https://mark44928.github.io/Mark44928/"
  echo
}