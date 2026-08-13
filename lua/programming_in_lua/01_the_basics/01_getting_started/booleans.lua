--[[ Lua has some interesting logic pertaining to booleans and logical operators ]]--

print(nil)           --> false
print(false)         --> false
print(0)             --> false

-- `and` returns its first operand if that operand is false, else the second
print(4 and 5)       --> 5
print(nil and 13)    --> nil
print(false and 13)  --> false

-- `or` returns its first operand if not false, else the second
print(0 or 5)        --> 0
print(false or "hi") --> "hi"
print(nil or false)  --> false

--[[ Lua idioms ]]--

-- default to "default", or any other value, if x is nil
if not x_absent then x_absent = "default" end
print(x_absent) --> "default"

-- ternaries: a ? b : c
a = false
b = "a is true"
c = "a is false"
print((a and b) or c)
print(a and b or c)

-- funky way of getting the max of two numbers
-- and returns its first operand if the first operand is false
-- or returns its second operand if the first operand is false
-- meaning, if x is more than y, the and returns the second operand
-- which becomes the first operand of the or-clause, meaning it returns
-- its first operand
x = 10
y = 5
print((x > y) and x or y)
