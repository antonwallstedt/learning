--[[ 3.1 ]]
--

-- my answers:
-- 0.0e: 0.0, 0xABFG: 16, 0xA: 1 0xFFFFFFFF: 48,  0x: 0, 0.1e1: 1.0 --

-- anwers:
-- correct:
-- .0e12: 0.0, 0x12: 18, 0xA: 10, 0xFFFFFFFF: 4294967295, 0x1P10: 1024 (0x1 * 2^10), 0.1e1: 1.0, 0x0.1p1: 0.125 (0x01 = 1/16 * 2^1)
-- invalid: .e12 no digits at all, 0.0e exponent with no digits, 0xABFG 'G' isn't hex, FFFF has no 0x prefix, 0x hex prefix with no digits

-- I really need to study my hex numbers...
-- 0x1A = 1*16^1 + A*16^0
--      = 1*16 + 10*1
--      = 26

-- Visualise as 537 = 5 hundreds + 3 tens + 7 ones in base 10

-- Hex floats...
-- 0xA.8p2 in three parts: 0x A .8 p 2

-- Whole part (A): A = 10
-- Fraction  (.8): 8/16 = 0.5
-- Exponent  (p2): x2^2 = x4
-- Result        : 10.5 x 4 = 42

-- Rule of thumb: digits before `x` normal hex integer, after `x` each digit / 16 raised to its position p + number, multiply everything by 2^number

--[[ 3.2 ]]
--
-- My initial instinct was to solve it algebraically, which comically arrives at -2 = -2, and of course, I really should
-- try and solve it theoretically.

-- 2^63 - 1 is max representation of 64 bit integers. The last bit is used as sign. -1 because we start counting from 0.
-- There are 2^63 patterns, but the max value is 2^63 because we start from 0. E.g. for 2^2

-- 00 = 0
-- 01 = 1
-- 10 = 2
-- 11 = 3
-- where 3 = 2^2 - 1

-- An important note here is if we utilise a full bit for sign, where 0 = +0 and 1 = -0 we waste a bit, because they
-- are the same value. Enter two's complement...

-- negate all bits, add 1 and we can simply compute subtraction as addition (lookup online...)
-- this means we store -2^63 as the maximum negative number
-- value = -b(n-1)2^n-1 + b(n-2)2^n-2 + ... + b0*2^0
-- if it was simply used for the sign (sign-magnitude method) we waste a bit space since it would encode +/- 0
-- but twos complement we just treat it as the negative most number possible with our bits and we can just
-- run simple addition for subtraction and discard the overflow which naturally becomes twos complement

-- math.maxinteger * 2 = -2 o -2 because 2^63 - 1 is the largest value that fits
-- inside a signed 64-bit int. Adding it to itself gives 2^64 - 2 mathematically, but that value is
-- too large to fit in 64 bits. Since Lua ints wrap around, the result is computed modulo 2^64, and the extra
-- bit that doesn't fit is discarded

-- math.mininteger * 2 = -2^63 * 2 = -2^64 mod 2^64 which is 0

-- math.maxinteger * math.maxinteger = (2^63 - 1)^2 = 2^126 - 2*2^63 + 1 = 2^126 - 2^64 + 1 mod 2^64 is 0 + 0 + 1
-- math.mininteger * math.minintteger = -2^63^2 = -2^126 mod 2^64 which is 0

--[[ 3.3 ]]
--
-- -10 1
-- -9  0
-- -8  2
-- -7  1
-- -6  0
-- -5  2
-- -4  1
-- -3  0
-- -2  2
-- -1  1
-- 0   0
-- 1   1
-- 2   2
-- 3   0
-- 4   1
-- 5   2
-- 6   0
-- 7   1
-- 8   2
-- 9   0
-- 10  1
-- remember in number theory positive mod results in positive outcome. same in Lua which computes
-- a % b <=> a - floor(a/b)*b

--[[ 3.4 ]]
--
-- 2.4178516392292583e+24 and 4.1359030627651384e-25
-- ^ is right associative meaning 2^3^4 = 2^81
-- - binds less tightly than ^ so 2^-3^4 = 2^(-(3^4)) = 2^-81 = 1 / 2^81
-- same as ordinary maths notation

--[[ 3. 5 ]]
--
-- 12.7 = numerator / 2^k = 127/10 which means j*127 / 10 * j = numerator / 2^k
-- can we scale the fraction neatly such that we can express the denominator in some power of two?
-- probably not, we wont be able to turn 10 such that it equals anything power of 2
-- can multiplying 10 by any power of 2 ever eliminate the factor of 5 in 5x2?
-- for 5.5 we have 11/2

-- what it reveals is that a decimal fraction has an exact binary representation only if its denominator
-- once reduced to lowest terms, is itself a power of 2 (i.e. only prime factor 2). if any othe rprime is stuck
-- in the denominator, the binary representation becomes infinitely repeating.

--[[ 3. 6 ]]
--
function cone_volume(height, angle)
	return 1 / 3 * math.pi * (height * math.tan(angle)) ^ 2 * height
end

function normal_dist()
	local u1 = math.random()
	local u2 = math.random()
	return math.sqrt(-2 * math.log(u1)) * math.cos(2 * math.pi * u2)
end
