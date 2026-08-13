--[[ 1.1 ]]--
function fact (n)
  if n < 0 then error("input cannot be negative") end
  if n == 0 then
    return 1
  else
    return n * fact(n - 1)
  end
end

--[[ 1.2 ]]-- i think loading with -i
function twice (x)
  return 2.0 * x
end

--[[ 1.3 haskell, sqlj ]]--

--[[ 1.4 ___ _end End NULL ]]--

--[[ 1.5 false ]] --
function is_typeof_nil_nil ()
  print(type(nil) == nil) -- should return false because type of nil is false, and false does not equal nil
end

--[[ 1.6 ]] --
-- == never coerces types, comparing non-boolean to true or false simply returns false
-- rather than raising an error or doing an implicit conversion
function is_boolean (x)
  print(x == true or x == false)
end

--[[ 1.7 not needed, just syntactic sugar. Just helpful for readability  ]]--

--[[ 1.8 ]] --
function print_name ()
  print(arg[0])
end
