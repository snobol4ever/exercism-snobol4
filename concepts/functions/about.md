# About

A function gives a stretch of program a name.
You call it with some values, its arguments, and it gives a value back.
`SIZE` and `REPLACE` are functions that SNOBOL4 brings with it, and `DEFINE` lets you add your own.

Functions are how a SNOBOL4 program stays readable.
A body is short, so the gotos inside it are easy to follow, and the main program becomes a list of calls with names that say what they do.

## Defining a function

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

`DEFINE` is itself a function, and it does its work when the program reaches it.
Nothing marks where a body ends, and SNOBOL4 does not know which statements belong to it.
So the body must be jumped over, and a function can be called only after its `DEFINE` has run.
Keeping the `DEFINE`, the jump, the body, and the label after it together, as above, is the usual way to write a function, and such a group can be moved from one program to another as it is.

## Giving back a value

Inside the body, the name of the function is also a variable.
It holds the null string when the body starts, and the value it holds when the body goes to `RETURN` is the value of the call.
In `first_move` the match captures straight into it.
`RETURN` is not a label of your own: it is the way out of every function.

A call is written with the `(` directly after the name, and it can stand wherever a value can.
A blank between the name and the `(` changes the meaning: `first_move ('HOP SKIP')` joins the variable `first_move` and a string.

A body can have any number of statements, and it can build its answer up.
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

The labels inside a body are not the function's own.
Every label in a file must differ from every other, so start the labels of a function with its name, as `count_next` does.

A function that never assigns to its name returns the null string.
Such a function is called for what it does, and the call can be a statement by itself.

```snobol4
  DEFINE('announce(player)')  :(announce_end)
announce  OUTPUT = player ' is next.'  :(RETURN)
announce_end
  announce('Ben')
```

```text
Ben is next.
```

## Arguments

A parameter holds a copy of the value that the call gave.
`count` changed its `round` and took every `HOP` out of it, and the caller's `game` was whole all the same.
Assigning to a parameter changes nothing outside the function.

The arguments are worked out before the function starts.
When one of them fails, the function is not called at all, and the statement fails.

A call may give fewer arguments than the function has parameters, and the parameters that are left over hold the null string.
`IDENT` with one argument tests for it, which gives a function a way to have a default.
A call that gives too many arguments is not an error either: the extra ones are worked out and thrown away.

```snobol4
  DEFINE('cheer(player,word)')  :(cheer_end)
cheer  word = IDENT(word) 'Well done'
  cheer = word ', ' player '!'  :(RETURN)
cheer_end
  OUTPUT = cheer('Ada')
  OUTPUT = cheer('Ada', 'Bad luck')
```

```text
Well done, Ada!
Bad luck, Ada!
```

## Failing

A function can fail, like a predicate, by going to `FRETURN` instead of `RETURN`.
The most usual reason is a match that fails: the function was asked for something that is not there.

```snobol4
  DEFINE('points(sheet,player)')  :(points_end)
points  sheet = ', ' sheet
  sheet ? ', ' player ' ' SPAN(&DIGITS) . points  :S(RETURN)F(FRETURN)
points_end
  scores = 'ADA 12, BEN 9, CLEO 15'
  OUTPUT = 'BEN has ' points(scores, 'BEN') ' points.'
  OUTPUT = 'DAN has ' points(scores, 'DAN') ' points.'  :S(sums)
  OUTPUT = 'DAN is not on the sheet.'
sums  OUTPUT = 'ADA and CLEO: ' points(scores, 'ADA') + points(scores, 'CLEO')
  OUTPUT = 'ADA and DAN: ' points(scores, 'ADA') + points(scores, 'DAN')
```

```text
BEN has 9 points.
DAN is not on the sheet.
ADA and CLEO: 27
```

[![DEFINE announces the function and its goto leads over the body. Each call sends the program to the label points and back: the call for BEN returns 9, and the call for DAN fails, so the statement that made it fails too.][functions-call]][functions-call-steps]

The picture follows the first two calls of the program: `player` and `sheet` are the parameters, which hold the arguments while a call is under way, and the null string before and after.

In the second statement of the body, the match is the test, the capture is the value, and the goto has the two ways out.
The first statement puts a comma and a blank in front of the sheet, so that every name on it has them in front, and the pattern asks for them.
That way only a whole name is found: without them, `EN` would be found at the end of `BEN`.

When the call fails, the statement that made the call fails as a whole, wherever in the statement the call stands.
The last line of the program prints nothing: one call that fails in the middle of a sum gives the sum up.

A function that only tests, and returns no value, is a predicate of your own: its body ends with `:S(RETURN)F(FRETURN)`, and a call of it can guard a value as `LT` and `IDENT` do.

## Local variables

A function often needs variables of its own.
Name them in the prototype, after the closing parenthesis, with commas between them.
They hold the null string when the body starts.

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

This is how it works.
When a function is called, the values that its parameters, its local variables, and its own name had in the rest of the program are put aside, and they are put back when the function returns.
Any other variable that the body uses is the program's variable: the body can read it, and a change to it stays.

## When a definition goes wrong

Four messages belong to definitions, and each has one usual cause.

| Message | Cause |
| --- | --- |
| `Return from level zero` | the goto over the body is missing, and the program ran into the body |
| `Undefined function or operation` | the call came before its `DEFINE` had run, or a name is misspelled |
| `Erroneous prototype` | a blank in the prototype, as in `'count(round, move)'` |
| `Undefined or erroneous goto` | the label after the body is missing or misspelled |

The first one is the one to remember, because it names what happened and not what you forgot.

```snobol4
  DEFINE('first_move(round)')
first_move  round ? BREAK(' ') . first_move  :(RETURN)
first_move_end
  OUTPUT = first_move('HOP SKIP JUMP')
```

```text
prog.sno:2: Error 18 in statement 2 at level 0
Return from level zero
```

The body ran without a call, and its `RETURN` had nowhere to return to.
The level in the message is the number of calls that are under way, and level zero is the main program.
On this track the message ends every test of the exercise, because the body is run into before any test has called anything.

One more mistake gives no message at all.
A function of yours that has the name of a built-in function takes its place: after `DEFINE('size(word)')`, every `SIZE` in the program calls yours.
The tests are a part of the same program, so they call it too.
Give your functions names of their own.

## Recursion

A function may call itself.
Each call has its own parameters and local variables, because the values of the call before are put aside.

```snobol4
  DEFINE('backward(word)letter')  :(backward_end)
backward  word ? POS(0) ANY(&UCASE) . letter =  :F(RETURN)
  backward = backward(word) letter  :(RETURN)
backward_end
  OUTPUT = backward('STRESSED')
```

```text
DESSERTS
```

The first statement takes a letter off the front of the word, and it is also the way out: when no letter is left, the match fails and the call returns the null string.
The second statement turns the rest of the word around, and puts the letter behind it.

Every call must hold on to its own `letter` while the calls inside it are at work, and the local variable does that.
Without `letter` after the parenthesis, all the calls would share one variable, and the answer would be `DDDDDDDD`.

A recursion needs a way out that is reached before the call of itself, or it never ends.
CSNOBOL4 allows about 200 calls inside one another, and a recursion that goes deeper is stopped with the message `Stack overflow`, at a level of about 200.
So recursion suits a problem that gets smaller fast, and a loop suits a long count.

To watch the calls, set the keyword `&FTRACE` to the number of calls and returns you want to see, for example `&FTRACE = 20`.
Each call is then printed with its arguments, and each return with its value and its level.

## A function by its name

`APPLY` calls the function whose name is in a string, so one statement can call different functions at different times.

```snobol4
  DEFINE('shout(text)')  :(shout_end)
shout  shout = REPLACE(text, &LCASE, &UCASE) '!'  :(RETURN)
shout_end
  DEFINE('whisper(text)')  :(whisper_end)
whisper  whisper = '(' text ')'  :(RETURN)
whisper_end
  voice = 'shout'
  OUTPUT = APPLY(voice, 'your turn')
  voice = 'whisper'
  OUTPUT = APPLY(voice, 'your turn')
```

```text
YOUR TURN!
(your turn)
```

[concept-replacement]: /tracks/snobol4/concepts/replacement

~~~~exercism/advanced
A function has a third way out, `NRETURN`, which returns a variable instead of a value, so that the call can stand on the left of an assignment.
The [Indirection][concept-indirection] concept shows it.

[concept-indirection]: /tracks/snobol4/concepts/indirection
~~~~
[functions-call]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/functions-call-light.svg
[functions-call-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/functions-call-light.svg#f0
