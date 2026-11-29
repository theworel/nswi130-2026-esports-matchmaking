# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repository is

A university software-architecture assignment (course NSWI130) designing an **esports matchmaking/tournament platform**. There is no application code: the deliverables are requirements documents and LaTeX/Beamer slide decks describing the architecture with the C4 model.

## Files and how they relate

- `featureDiscovery` — raw user stories per actor (Player, Esports Fan, Tournament Organizer, Administrator), with `(core)` markers.
- `FeatureBreakdown.md` — the core features expanded into step-by-step breakdowns and grouped responsibilities: entering a ranked match (queue + ELO), watching a livestream, creating/joining a team, creating/managing a tournament, creating/managing tournament matches. This is the source of truth the diagrams are derived from.
- `esports_c4_diagrams.tex` — all C4 diagrams (redrawn in TikZ from a Miro board): system context, containers, Backend API components, deployment, and three dynamic diagrams (ranked queue, livestream, tournament creation).
- `esports_presentation.tex` — a shorter overview deck (LaTeX port of a Google Slides deck) summarising features, responsibilities by layer, and the C4 levels.

When a feature or responsibility changes in `FeatureBreakdown.md`, check both `.tex` decks for diagrams/slides that need to stay consistent.

## Architecture modelled

- **Actors:** Player, Esports Fan, Tournament Organizer, Administrator.
- **External systems:** Game Platform (game client/servers that run matches and report results), Video Streaming Service, Notification Service.
- **Containers:** Web App (React SPA), Backend API (Java, Spring Boot), Real-time Server (Node.js, WebSocket — match-found notifications, chat), PostgreSQL database.
- **Backend API components:** controllers (Account, Team, Tournament, Match), feature components (Matchmaking, Livestream, Moderation, Notification), and one repository per data area (Account and Team, Tournament, Match, Stream and Chat) that persists to the database.
- **Deployment:** Load Balancer → API Server, Real-time Server, Database Server, plus scaled-out Game Server ×N and Streaming Server ×N nodes.

Known naming inconsistency: the container diagram calls the database "Main Database", while the component, deployment and dynamic diagrams and the presentation call it "Platform Database".

## Building the slides

TeX Live is installed (`pdflatex`, `latexmk`). The `Makefile` builds every `*.tex` in the root with `latexmk -pdf`:

```sh
make                          # build all decks
make esports_c4_diagrams.pdf  # build one deck
make clean                    # remove aux files (incl. Beamer .nav/.snm/.vrb), keep PDFs
make distclean                # also remove PDFs
```

## LaTeX conventions

- Both decks are 16:9 Beamer and define the C4 colour palette (`c4person`, `c4system`, `c4container`, `c4component`, `c4external`, …) and TikZ node styles (`person`, `system`, `container`, `component`, `external`, `database`, `depnode`, `infra`, `boundary`, `rel`, `lbl`) in their preambles. Reuse these styles instead of styling nodes inline.
- Element labels use `\el{Name}{Type: technology}{Description}` and person nodes get a head via `\head{node}`.
- Following C4 notation (see the "Notation" frame): arrows go one way and are labelled with what the relationship does; in dynamic diagrams the labels are numbered in the order the interactions happen.
