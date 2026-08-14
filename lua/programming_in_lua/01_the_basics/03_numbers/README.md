# Numbers

## Numerals

Both integer and floats have type "number":

```lua
type(3)   --> number
type(3.5) --> number
```

Lua 5.3 introduced integers, which was the hallmark of that release.

Integer and floats with the same values compare as equal, e.g. 1 == 1.0.

Distinguishing between integer and float:

```lua
math.type(3)   --> integer
math.type(3.0) --> float
```

## Arithmetic Operators

> the programmer may choose mostly to ignore the difference between integers and floats to assume complete control over the representation of each number".

Addition, subtraction, multiplication and negation of integer(s) results in an integer. Integers are closed under these operations.

In case of mixed operands, it results in a float.

Division does not follow that rule, because division of two integers need not to be an integer. Integers are not closed under division.

Floor division rounds towards `-inf` ensuring an integral result for all operands. Two integers produces an integer, otherwise a float (with an integral value).

Modulo follows $a % b == a - ((a // b) * b)$, and has some unexpected uses. For instance, $x - x % 0.01$ results in exactly two decimial digits, and with 0.001 exactly 3.

## Relational Operators

~= is the negation of equality. Otherwise the usual...

## Rounding Functions

```lua
math.modf(3.3)  --> 3 0.3
math.modf(-3.3) --> -3 -0.3
```

`modf` rounds towards 0, ceil and floor as expected. `modf` additionally returns the fractional part of the number as a second result.
