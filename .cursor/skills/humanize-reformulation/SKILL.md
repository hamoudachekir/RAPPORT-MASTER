---
name: humanize-reformulation
description: >-
  Humanise and reformulates French academic text to sound natural, less
  AI-generated, while keeping meaning, citations, and LaTeX structure. Use when
  the user asks to humanize, reformulate, réécrire, fluidifier, détectoriser,
  improve style, reduce repetition, or make PFE/mémoire prose sound more human.
---

# Humanize & Reformulation (FR académique)

## Prefer the official Humanizer first

This project also installs **[blader/humanizer](https://github.com/blader/humanizer)** in `.agents/skills/humanizer` (33 Wikipedia-based AI-writing patterns, no-fabrication rule, voice calibration).

- For general “make this less AI”: invoke **`humanizer`** / `@humanizer`
- Use **this skill** as an overlay when the text is **French academic / PFE / mémoire**: keep register soutenu, citations `(Auteur, année)`, and LaTeX

## Goal

Rewrite French academic prose so it reads like a careful Master student: **clear, varied, precise** — not robotic, not marketing, not slang.

## When invoked

1. Take the user passage (or the open `.tex` section) as source of truth.
2. Preserve: meaning, citations `(Auteur, année)`, proper nouns, technical terms, LaTeX commands.
3. Improve: rhythm, lexical variety, transitions, grammar, French academic idioms.
4. Return either (a) revised LaTeX in place, or (b) before/after if the user only wants a draft.

## Humanize checklist (apply all)

### Cut AI tells
- Drop stacked openers: *Il est important de noter que*, *Dans le monde d’aujourd’hui*, *En conclusion, il convient de souligner*
- Avoid synonym stuffing and parallel triple lists (*efficacité, efficience et performance*) without need
- Reduce empty intensifiers: *fondamentalement*, *particulièrement crucial*, *véritable levier stratégique* (keep if earned)
- Break monotone sentence length: mix short claims and longer elaborations

### Prefer human academic moves
- Concrete verbs: *montre*, *met en évidence*, *restreint*, *articule*
- Explicit stance: *Toutefois*, *En revanche*, *Plus précisément*
- Local cohesion: repeat a key term rather than inventing a new synonym each sentence
- Keep **one conceptual spine** per paragraph

### French quality
- Fix calques from English (*opportunité* misused, *adresser un problème*, *challenger*)
- Prefer *chaîne d’approvisionnement* / *supply chain* consistently with the surrounding chapter
- Accords, prepositions, and article use before acronyms (l’IoT, la blockchain)

### LaTeX
- Do not strip `\textit{}`, `\cite`-like author–date strings, `\label`, table environments
- Keep escaping: `\&`, `\%`, `---`

## Reformulation modes

| User intent | Behaviour |
|-------------|-----------|
| *humanise* / *moins IA* | Same meaning, more natural voice |
| *reformule* / *réécris* | Freer rewrite; may reorganize sentences |
| *condense* | Shorter; cut redundancy only |
| *approfondis* | Keep voice; add analytical depth (no fake sources) |
| *académise* | Raise register; remove oral turns |

Default if unclear: **humanise + light reformulation**.

## Process

```text
1. Identify AI/awkward spots
2. Rewrite paragraph by paragraph
3. Check citations still attached to the right claim
4. Read aloud mentally for rhythm
5. Deliver revised text (edit files when asked to update the rapport)
```

## Output rules

- Do not claim the text is “undetectable” or advise academic dishonesty
- Do not invent references while polishing
- If a sentence is empty rhetoric, delete or replace with a substantive claim
- Flag unresolved issues: `[À VÉRIFIER: citation]`, `[À PRÉCISER]`

## Mini example

**Avant (IA):**  
Il est important de noter que la transformation digitale constitue un véritable levier stratégique majeur permettant aux entreprises d’améliorer significativement leur performance globale.

**Après (humain):**  
La transformation digitale reconfigure les sources d’avantage concurrentiel : elle ne se limite pas à automatiser des processus, elle change la manière dont la valeur est créée et captée (Verhoef et al., 2021).

## Related

- Structure and research argumentation: **master-research-writing**
- Extra patterns: [examples.md](examples.md)
