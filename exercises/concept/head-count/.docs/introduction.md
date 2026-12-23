# Introduction

## Functions

By now you have written the same few statements more than once: the match that takes a word off a string, the loop that replaces every match.
A function gives such a stretch of program a name.
You call it with some values, its arguments, and it gives a value back.
`SIZE` and `REPLACE` are functions that SNOBOL4 brings with it, and `DEFINE` lets you add your own.

### Defining a function

```snobol4
  DEFINE('first_move(round)')  :(first_move_end)
first_move  round ? BREAK(' ') . first_move  :(RETURN)
first_move_end
  OUTPUT = first_move('HOP SKIP JUMP')
```

```text
HOP
```

A definition has three parts.

- The call of `DEFINE` announces the function.
  Its argument is a string, the prototype: the name of the function, and in parentheses the names of its parameters, with commas between them and no blanks.
- The body starts at the label that has the name of the function.
  Inside the body, the parameters hold the arguments of the call.
- The goto `:(first_move_end)` on the first line jumps over the body, to a label placed after it.
  `DEFINE` is a function like any other, and it does its work when the program reaches it; the body must not run until somebody calls the function.

Inside the body, the name of the function is also a variable.
The value it holds when the body goes to `RETURN` is the value of the call.
Here the match captures the first move straight into it.
`RETURN` is not a label of your own: it is the way out of every function.

A call is written with the `(` directly after the name, without a blank, and it can stand wherever a value can.

### A body of several statements

The variable with the function's name holds the null string when the body starts, and the body can build its answer up in it.
The [Replacement][concept-replacement] concept counted the hops of a round with a loop.
Here such a loop gets a name, and counts any move: it takes one out for as long as it finds one.

```snobol4
  DEFINE('count(round,move)')  :(count_end)
count  count = 0
  round = ' ' round ' '
count_next  round ? ' ' move ' ' = ' '  :F(RETURN)
  count = count + 1  :(count_next)
count_end
  game = 'HOP SKIP HOP JUMP HOP'
  OUTPUT = count(game, 'HOP') ' hops and ' count(game, 'SKIP') ' skip'
  OUTPUT = game
```

```text
3 hops and 1 skip
HOP SKIP HOP JUMP HOP
```

The body first puts a blank at each end of the round, so that every move has a blank on both sides.
The pattern asks for both blanks, and the replacement puts one of them back.
That way only a whole move is counted: without the blanks, a `HOP` would also be found in `HOPS` and in `HOPSCOTCH`.

A parameter holds a copy of the value that the call gave.
The function changed its `round` and took every `HOP` out of it, and the caller's `game` is whole all the same.

The labels inside a body are not the function's own.
Every label in a file must differ from every other, so start the labels of a function with its name, as `count_next` does.

### Failing

A function can fail, like a predicate, by going to `FRETURN` instead of `RETURN`.
The most usual reason is a match that fails: the function was asked for something that is not there.

```snobol4
  DEFINE('points(sheet,player)')  :(points_end)
points  sheet = ', ' sheet
  sheet ? ', ' player ' ' SPAN(&DIGITS) . points  :S(RETURN)F(FRETURN)
points_end
  scores = 'ADA 12, BEN 9, CLEO 15'
  OUTPUT = 'BEN has ' points(scores, 'BEN') ' points.'
  OUTPUT = 'DAN has ' points(scores, 'DAN') ' points.'  :S(told)
  OUTPUT = 'DAN is not on the sheet.'
told
```

```text
BEN has 9 points.
DAN is not on the sheet.
```

[![DEFINE announces the function and its goto leads over the body. Each call sends the program to the label points and back: the call for BEN returns 9, and the call for DAN fails, so the statement that made it fails too.][functions-call]][functions-call-steps]

In the picture, `player` and `sheet` are the parameters: they hold the arguments while a call is under way, and the null string before and after.

In the second statement of the body, the match is the test, the capture is the value, and the goto has the two ways out.
The first statement puts a comma and a blank in front of the sheet, and the pattern asks for them, so that only a whole name is found: `EN` is not taken for the end of `BEN`.

When the call fails, the statement that made the call fails as a whole, so the caller can test and fetch in one statement.

### Local variables

A function often needs variables of its own.
Name them in the prototype, after the closing parenthesis, with commas between them.
They hold the null string when the body starts, and whatever the rest of the program keeps in variables of the same names is left untouched.

```snobol4
  DEFINE('initials(names)name')  :(initials_end)
initials  names = names ' '
initials_next  names ? POS(0) BREAK(' ') . name ' ' =  :F(RETURN)
  initials = initials SUBSTR(name, 1, 1)  :(initials_next)
initials_end
  name = 'Dan'
  OUTPUT = initials('ADA BEN CLEO')
  OUTPUT = name
```

```text
ABC
Dan
```

Without `name` after the parenthesis, the function would work on the program's own `name`, and the last line would print `CLEO`.
A variable that is neither a parameter nor a local is the program's variable: a body can read it, and a change to it stays.

### When a definition goes wrong

Four messages belong to definitions, and each has one usual cause.

| Message | Cause |
| --- | --- |
| `Return from level zero` | the goto over the body is missing, and the program ran into the body |
| `Undefined function or operation` | the call came before its `DEFINE` had run, or a name is misspelled |
| `Erroneous prototype` | a blank in the prototype, as in `'count(round, move)'` |
| `Undefined or erroneous goto` | the label after the body is missing or misspelled |

The first one names what happened, and not what you forgot: the body ran without a call, and its `RETURN` had nowhere to return to.
On this track it ends every test of the exercise, because the body is run into before any test has called anything.

[concept-replacement]: /tracks/snobol4/concepts/replacement
[functions-call]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/functions-call-light.svg
[functions-call-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/functions-call-light.svg#f0
