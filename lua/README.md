# Lua Install

For my purposes I will be using Lua 5.1, due to Computer Craft—the intended end-goal of this undertaking—using that version.

I have installed `mise` using Homebrew, such that I can run `mise use -g lua@5.1` to set the global Lua version.

But also for it's neat `.mise.toml` per-project overrides:

```toml
[tools]
lua = "5.1"
```
