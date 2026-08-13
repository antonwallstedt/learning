- chunks: e.g. a file or a single line in interactive mode, a sequence of commands.
- Older versions of Lua, in interactive mode, requires preceding expression with an equals sign for evaluation.
```lua
> a = 15
> = a^2
```
- Using `-i` is quite neat. Allows to enter interactive mode after a chunk has executed. Useful for debugging.
- `dofile` is also useful. With this we can load in a chunk into interactive mode and call, e.g. functions, from said chunk.
```lua
function norm (x, y)
  return math.sqrt(x^2 + y^2)
end

function twice (x)
  return 2.0 * x
end
```

```lua
> dofile("lib1.lua") -- loads library
> n = norm(3.4, 1.0)
> twice(n)
```

- interpreter stores args into an `arg` table.
% lua script a b c
gives
```lua
arg[0] = "script"
arg[1] = "a"
arg[2] = "b"
arg[3] = "c"
```
