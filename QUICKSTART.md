# Okami Forge — Quickstart (private beta)

Okami Forge is an AI coding assistant for your terminal. You describe what
you want; a small team of agents does it inside your project:

- 🐺 **Okami** understands your intent and coordinates the work
- 🐗 **Tengu** writes the code
- 🦊 **Kitsune** reviews it against the spec
- ⚡ **Raijin** writes the tests
- the **Harness** runs your project's own checks to prove it actually works

It's language-agnostic — TypeScript, Python, Go, Rust, whatever your
project already uses.

---

## 1. Install

```sh
curl -fsSL https://okamiforge.dev/install | sh
```

This drops a single `okami` binary in `~/.local/bin` (Linux & macOS,
Intel or Apple Silicon). If `okami` isn't found afterward, add that to
your PATH:

```sh
export PATH="$HOME/.local/bin:$PATH"   # add to ~/.bashrc or ~/.zshrc
```

**macOS note:** if you download the binary another way and macOS says
*"cannot be verified"*, clear the quarantine flag once:
`xattr -d com.apple.quarantine ~/.local/bin/okami`. The `curl | sh`
install above avoids this. (Proper Apple signing is coming.)

---

## 2. Log in

```sh
okami login
```

It opens your browser to `okamiforge.dev` to authorize the CLI, then
you're set. **Access is invite-only** during the beta — use the account
you were given.

---

## 3. Use it

From inside a git project:

```sh
cd ~/your-project
okami
```

Then just talk to it. Examples:

- `add a debounce(fn, ms) helper in src/util with tests`
- `run the project checks`
- `write tests for the parser module`
- `review src/auth.ts — anything unsafe?`

**First time in a project?** Say `bootstrap the project memory`. Okami
reads your repo and writes a short `.okami/` memory (conventions, how to
run tests, architecture) so every later run is faster and more accurate.

**What you'll see:** the agents work in stages, streaming as they go
(🐗 implementing → 🦊 reviewing → ⚡ testing → checks). A turn ends with an
honest GREEN/RED — Okami won't claim something works when the checks are
red.

**Running commands:** when an agent needs to run something (tests, an
install), it asks first — you see the *exact* command and approve with
`y` (or deny with `n`). Nothing runs on your machine without your OK.

**Handy keys:** `Esc` cancels a running turn · `↑` recalls previous
messages · `\` + Enter (or `Ctrl+J`) adds a newline · `/help` lists
commands · `/undo` reverts the last turn's file changes.

---

## What to expect

- A real code task runs in roughly **1–3 minutes** and costs **cents**
  (the platform covers it during the beta). Bigger tasks take longer.
- Agents write **directly to your working tree**. Commit or stash your
  own uncommitted changes first so their edits stay separable — Okami
  warns you if the tree is dirty. `/undo` reverts the last turn.

## Known limits (beta)

- Invite-only; public sign-ups are closed.
- The CLI is the product right now (the IDE is next).
- The autonomous "ship a whole feature" pipeline isn't exposed yet —
  this is the interactive assistant.

## Report anything

Weird output, a crash, a slow turn, a wrong result — **screenshot the
terminal and send it to Julia**. Rough edges are expected; your reports
are exactly what makes it better.
