# About

SNOBOL4 is a language made for working with text.
It was designed at Bell Telephone Laboratories in the 1960s, and it runs today as CSNOBOL4, the implementation that this track uses.

## A whole program

```snobol4
  OUTPUT = 'hop, skip, jump'
END
```

```text
hop, skip, jump
```

A program is a list of statements, one to a line.
They run from the top to the bottom, and the program stops at the line that says `END`.
`END` starts in the first column of its line; a statement has blanks in front of it, and these lessons use two.

Every program needs its `END` line: without it CSNOBOL4 runs nothing, and answers `Missing END statement`.
The lessons leave the line out of their examples to save room.

## Variables

An assignment such as `squares = 10` gives a value to a variable.
The `=` needs a blank on each side.

A variable is created the first time it is used.
There are no declarations, and no variable has a type: it can hold an integer now and a string a moment later.

A name starts with a letter, and may go on with letters, digits, dots, and underscores.
The dot is an ordinary character of a name: `input.minutes` is one variable, and has nothing to do with the built-in variable `INPUT`.

## Capital letters and small letters

The names that SNOBOL4 itself provides are in capital letters: the special variable `OUTPUT`, functions such as `SIZE`, and the label `END`.

CSNOBOL4 normally treats capital and small letters as the same in a name, so it would let you write `output` as well.
That is a convenience, and it can be switched off, as it is in some other SNOBOL4 systems.
With it off, `output` is a variable of your own, and assigning to it prints nothing.

These lessons write every built-in name in capitals, and every name that a program makes up in small letters, spelled the same way each time.
A program written like that runs the same with the convenience on or off.

## Integers and strings

An integer is written with digits.
A string is written between single quotes or between double quotes, which gives you a way to put a quote inside a string.
There are no escape sequences: every character between the quotes stands for itself.

```snobol4
  OUTPUT = "It is Ada's turn."
  OUTPUT = 'Ben says "jump".'
```

```text
It is Ada's turn.
Ben says "jump".
```

## Printing and reading

`OUTPUT` is a special variable.
Whatever is assigned to it is printed as a line, and an assignment with nothing after the `=` prints an empty line.

Its partner is `INPUT`: each time a program takes its value, as in `player = INPUT`, it gets the next line that was typed or piped into the program.
On this track the tests hand your solution its data in variables, so `INPUT` waits for the [Input and Output][concept-input-output] concept.
`OUTPUT` is useful from the first day: printing a value is the plainest way to see what a solution is doing.

## Arithmetic

The operators `+`, `-`, `*`, and `/` work on integers, and `**` raises to a power.
Multiplication and division are done before addition and subtraction, and parentheses change the order.
Dividing one integer by another gives an integer: the remainder is dropped.

```snobol4
  hop = 2
  jump = 5
  OUTPUT = 3 * hop + jump
  OUTPUT = 3 * (hop + jump)
  OUTPUT = 17 / 5
  OUTPUT = 2 ** 10
```

```text
11
21
3
1024
```

An operator between two values needs a blank on each side.
A minus sign that belongs to one value is written against it: `-hop`.

When `*` and `/` meet in one expression, SNOBOL4 does something that few other languages do.
The [Numbers][concept-numbers] concept tells what; until then, use parentheses there.

## Concatenation

To join two values, write them side by side with a blank between them.
SNOBOL4 has no operator sign for this: the blank does the work.

Numbers and strings convert by themselves.
A number in a concatenation becomes a string, and a string of digits in a sum becomes a number.

```snobol4
  player = 'Ada'
  hops = 3
  jumps = 4
  OUTPUT = 'Well done, ' player '!'
  OUTPUT = hops ' hops and ' jumps ' jumps make ' hops + jumps ' moves'
  OUTPUT = '12' + 3
```

```text
Well done, Ada!
3 hops and 4 jumps make 7 moves
15
```

Arithmetic is done before concatenation, which is why the second `OUTPUT` statement needs no parentheses.

## The null string

A variable that has never been given a value holds the null string, the string with no characters in it.
An assignment with nothing after the `=`, such as `player =`, gives the null string back to a variable.
Joining the null string to something changes nothing, and in a sum the null string counts as 0.
The [Null String][concept-null-string] concept shows what programs make of that.

## More about the layout of a line

What a line means depends on its first column.

| First column | The line is |
| --- | --- |
| a letter or a digit | a label, with or without a statement after it: the label runs up to the first blank |
| a blank | a statement without a label |
| `*` | a comment |
| `+` | the continuation of the statement on the line before |

So a statement must not start in the first column, or its first word would be taken for a label.
A statement that is too long for one line goes on in a continuation line: break it where it has a blank.

```snobol4
*  The players of this round.
  OUTPUT = 'Ada, Ben, and Cleo play hopscotch '
+ 'on a court of ten squares.'
```

```text
Ada, Ben, and Cleo play hopscotch on a court of ten squares.
```

Several statements can share a line when a semicolon separates them, as in `hop = 2; jump = 5`.

These lessons lay a line out in one way throughout: two blanks between a label and its statement, or in front of a statement that has no label, two blanks in front of the colon of a goto, and one blank everywhere else.

## Labels and gotos

A label names a place in a program.
A statement can end with a goto: a colon, and then a label in parentheses.
The colon needs a blank in front of it.
When the statement has run, the program goes on at the label.

```snobol4
  OUTPUT = 'hop'  :(landing)
  OUTPUT = 'skip'
landing
  OUTPUT = 'jump'
```

```text
hop
jump
```

[![The first statement prints hop, and its goto leads to the label landing, over the statement that would print skip. From landing the program runs on, prints jump, and stops at END.][basics-goto]][basics-goto-steps]

This picture is a flow diagram, and it shows the program as it ran.
The pointer goes from statement to statement, a statement turns green when it has done its work, and the arrow is the goto that was taken.
Every flow diagram in these lessons is drawn from a record of what CSNOBOL4 did with the program, statement by statement.
It plays by itself; click it to open it alone, where the two arrows at its top right take you through it one step at a time.

A label can also stand in front of a statement on the same line: `landing  OUTPUT = 'jump'` does the same.

SNOBOL4 has no `if` and no `while`.
Every choice and every loop is made with gotos, and the [Gotos][concept-gotos] concept is about them.

## Mistakes that give no error

Some mistakes are answered with a wrong result, and with no message at all.

```snobol4
  points = 7
  OUTPUT = points + 1
  OUTPUT = points +1
  OUTPUT = point + 1
```

```text
8
71
1
```

With a blank in front of the `+` and none behind it, the `+` belongs to the `1`.
Two values then stand side by side, and they are joined: `7` and `1` make `71`.

`point` is a spelling mistake, and SNOBOL4 takes it for a new variable.
It holds the null string, which counts as 0 in a sum.

So when a result surprises you, look at the blanks and at the spelling first.

## Mistakes that give a message

A statement that is not written by the rules is found before the program starts, and then no statement runs.
This program was in a file called `prog.sno`.

```snobol4
  OUTPUT = 2+3
```

```text
          OUTPUT = 2+3
                   ^
prog.sno:1: *** Illegal character in element

ERRORS DETECTED IN SOURCE PROGRAM
```

The answer shows the line, a mark under the place where SNOBOL4 gave up, and the name of the file with the number of the line.
A missing blank beside `=` gets the same message.

Other mistakes show up while the program runs, and stop it there.

```snobol4
  move = 'hop'
  OUTPUT = move + 1
```

```text
prog.sno:2: Error 1 in statement 2 at level 0
Illegal data type
```

The first line names the file and the line, and the second line says what went wrong: here, a word in a sum.

## A solution on this track

Your solution to an exercise is a file of statements that ends with `END`, but it does not run by itself.
The tests read the file, and run its statements once for each test.

Before each run, the tests put the data of the test in variables whose names start with `input.`, such as `input.minutes`, and the name of the task in the variable `property`.
Your statements leave their answer in the variable `result`, which may hold an integer or a string and nothing else.
These are variables of the tests, not of SNOBOL4, and the tests write them in small letters.
Hello World wrote `RESULT`, and some stubs write `INPUT.YEAR`: the tests run with CSNOBOL4's usual setting, in which both spellings name the same variable.

The file you start from is called a stub.
Near its top stands `:($property)`, a goto to the label whose name is in `property`, so each test runs one section of the file.
A section starts at its label and ends with `:(done)`, and `done` is the label on the line above `END`.
No statement of a solution may go to `END` itself: that ends the tests as well, and they stop without an error and without their last line, the one that counts them.

Your variables keep their values from one test to the next, and so does `result`.
Give a variable its first value in the section that uses it, and do not count on it holding the null string.
A statement above `:($property)` runs for every test, which makes that the place for a value that all the sections share.

The tests keep values of their own in the variables `expected`, `description`, and `null`, and in variables whose names start with `test`.
A solution that assigns to one of them gets verdicts that have nothing to do with its answers, so do not use those names, and do not use `compiled`, `cmprep`, or `nextword` either, which belong to the tests too.

A test that fails does not show the answer it got.
To see it, put `OUTPUT = result` on a line of its own under the label `done`: the answer is printed above the line of its test.

On your own computer the messages differ from those of the website.
A statement of your solution that is not written by the rules shows as `Undefined or erroneous goto` at a line of `test.sno`, before the first test; `snobol4 -n lasagna.sno`, with the name of your file, then shows the statement and a mark under the place.
A mistake that shows up while a test runs is reported with a line of `test.sno` too, and not with the line of your file.

## What is coming

Sums and joined strings can be had in any language.
What SNOBOL4 was made for is the pattern: a statement can look for something in a string, and put something else in its place.

```snobol4
  game = 'HOPSCOTCH'
  game ? 'HOP' = 'BUTTER'
  OUTPUT = game
```

```text
BUTTERSCOTCH
```

The concepts [Pattern Matching][concept-pattern-matching] and [Replacement][concept-replacement] lead there.

[concept-gotos]: /tracks/snobol4/concepts/gotos
[concept-input-output]: /tracks/snobol4/concepts/input-output
[concept-null-string]: /tracks/snobol4/concepts/null-string
[concept-numbers]: /tracks/snobol4/concepts/numbers
[concept-pattern-matching]: /tracks/snobol4/concepts/pattern-matching
[concept-replacement]: /tracks/snobol4/concepts/replacement
[basics-goto]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/basics-goto-light.svg
[basics-goto-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/basics-goto-light.svg#f0
