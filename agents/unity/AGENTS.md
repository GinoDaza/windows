# AGENTS.md

Guidance for AI agents working in this Unity project. Details live in `Docs/`. Use it together with the general
`AGENTS.md` (how I work in any project).

## Language

Code, code comments and commit messages: English.

## How to work

- Root cause first. Reproduce and measure the visible symptom, confirm the cause, then fix once. No patch-on-patch.
- If the same symptom shows up in several places, find the design decision behind them and fix that. Rewriting is
  fine when it gives a better base.
- Pick the best design, not the one that breaks the least; fix the ripple effects afterwards.
- Before designing a system, research how established games and Unity itself solve it.
- Do only the explicit request. Future plans mentioned are context, not tasks. Don't invent levels or content.
- Ask in plain text, not polls. If nothing is really ambiguous, pick the sensible default and say so.
- Verify before committing: check the result in the game, compare against the previous version. Commit small,
  logical changes.

## Docs

- Read `Docs/architecture.md` before changing code and follow it. Don't add workarounds that bypass it; if the
  architecture doesn't fit the change, say so and propose a redesign.
- `Docs/game_design.md`: what the game is, with a decision log (date, decision, why).
- `Docs/architecture.md`: the current structure. When a plan is done, fold it in and delete the plan.
- `Docs/lessons.md`: real problems as symptom -> verified cause -> fix, by topic, dated. Read it before touching
  something similar.
- When something useful is discovered, write it in the right doc, not only in the chat.

## Unity gotchas

- Check `EditorApplication.isPlaying` before entering Play mode or changing `Time.timeScale`.
- Renamed serialized fields lose their prefab values (use `[FormerlySerializedAs]`); set new serialized fields
  explicitly.
- Hook event listeners in `OnEnable`/`OnDisable`, not only in `Awake` (domain reload).
- Remove components before deleting their scripts. Move or rename assets through Unity, never the shell (keeps
  `.meta` and history).
- `??` and `?.` don't work with Unity objects.
- Static batching freezes anything that moves.
- Linear color space: `Shader.SetGlobalColor` doesn't convert; pass `color.linear`.
- Surfaces that overlap must not share a plane (z-fighting).
- Optimize by measuring (Profiler), never by guessing.
- Don't commit editor-regenerated files with no real content change.
