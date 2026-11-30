# Learning Notes

Use this file as a personal notebook. Add dated entries as you study.

## Template

```text
### YYYY-MM-DD
Module:
What I ran:
What I understood:
What confused me:
Question for mentor:
```

## Starter notes (repository setup)

### 2026-03-30
Module: Setup + overview  
What I ran: Hyperon import check (`0.2.10`)  
What I understood: MeTTa programs are atoms; `!` evaluates; `=` defines reduction rules; `match` queries a space.  
What confused me: overlapping recursive patterns can hang; prefer `if` guards for numeric recursion.  
Question for mentor: Which MeTTa style does OpenPsi prefer for knowledge encoding?

---

## Key reminders

- Prefix notation: `(+ 5 3)` not `5 + 3`
- No `!` usually means "store in space"
- `match &self pattern output`
- Safe recursion: `(= (f $n) (if (> $n 0) ... base))`
- Multiple matching rules can return multiple answers

---

## Concepts I want to revisit

- [ ] Spaces vs conceptual AtomSpace wording
- [ ] Forward chaining controlled from Python
- [ ] Types in larger programs
- [ ] How MeTTa fits into OpenPsi / cognitive architecture discussions
