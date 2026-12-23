# Instructions

The calculator in the school office does its sums well, and stops dead at the first thing that it does not expect.
In this exercise you are going to make this simple calculator safe to use.

The calculator works with whole numbers.
The tests give it two numbers in `input.first` and `input.second`, and the sign of an operation in `input.operation`.
It answers with one line of text in `result`.

Two kinds of trouble can come, and each has a tool of its own: a question that you ask before you calculate, and a trap for the trouble that only the interpreter can find.

All four tasks are done in the one section of the stub, `calculate`.

## 1. Do the calculation

The calculator knows four operations: `+` adds, `-` subtracts, `*` multiplies, and `/` divides.
Assign to `result` a line with the first number, the sign, the second number, an equals sign, and the answer, with one blank between them.

| `input.first` | `input.operation` | `input.second` | `result` |
| --- | --- | --- | --- |
| `16` | `+` | `51` | `16 + 51 = 67` |
| `9` | `-` | `12` | `9 - 12 = -3` |
| `32` | `*` | `6` | `32 * 6 = 192` |
| `512` | `/` | `4` | `512 / 4 = 128` |

## 2. Take whole numbers only

Somebody is bound to type a word where a number belongs, or a number with a fraction.
A word would be an error, and an error stops the program.
A fraction would be no error at all: SNOBOL4 would calculate with it, and the calculator would give an answer that it was not built to give.

So ask first.
When `input.first` or `input.second` is not a whole number, assign `Whole numbers only.` to `result`, and do not calculate.

| `input.first` | `input.operation` | `input.second` | `result` |
| --- | --- | --- | --- |
| `twelve` | `+` | `3` | `Whole numbers only.` |
| `2.5` | `+` | `1` | `Whole numbers only.` |

## 3. Survive what the interpreter refuses

Two whole numbers can still make a calculation that cannot be done.
A division by zero is one, and you could ask about that beforehand.
Task 4 brings one that nobody can ask about, a number that grows too large for the machine.
So do not ask: let the calculation try, catch the error, and let the interpreter say what was wrong.

When the calculation ends in an error, assign to `result` the word `Error`, the number of the error, a colon, and the text of the error.

| `input.first` | `input.operation` | `input.second` | `result` |
| --- | --- | --- | --- |
| `512` | `/` | `0` | `Error 2: Error in arithmetic operation` |
| `6` | `*` | `7` | `6 * 7 = 42` |

After every calculation `&ERRLIMIT` must be 0 again, whether the calculation was done, was refused, or ended in an error.
An error anywhere else in your solution then still stops the program as it should.
Some tests look at this.
They come in at the label `limit_after` of the stub and run on into your section, and the line under `done` joins the value of `&ERRLIMIT` to their answer.

| `input.first` | `input.operation` | `input.second` | `result` of such a test |
| --- | --- | --- | --- |
| `20` | `/` | `4` | `20 / 4 = 5 [limit 0]` |
| `20` | `/` | `0` | `Error 2: Error in arithmetic operation [limit 0]` |

## 4. Add two operations

Give the calculator two more operations: `%` is the remainder of a division, and `^` raises the first number to the power of the second.
They need no questions of their own, and for `^` there is no question to ask: `2 ^ 62` is a number that the machine can hold, and `2 ^ 63` is an error.
What you wrote for task 3 catches their errors as well, whatever they are.

| `input.first` | `input.operation` | `input.second` | `result` |
| --- | --- | --- | --- |
| `17` | `%` | `5` | `17 % 5 = 2` |
| `2` | `^` | `10` | `2 ^ 10 = 1024` |
| `17` | `%` | `0` | `Error 2: Error in arithmetic operation` |
| `2` | `^` | `63` | `Error 2: Error in arithmetic operation` |

CSNOBOL4 does not catch every power that is too large: some give a wrong number without a word.
The tests use only powers that it does catch.
