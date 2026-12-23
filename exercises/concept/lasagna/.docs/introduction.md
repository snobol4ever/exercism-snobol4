# Introduction

## Basics

SNOBOL4 is a language made for working with text.
This lesson is the ground under all the others: how a program is laid out, and how it keeps values, does sums, and joins strings.

### A whole program

```snobol4
  OUTPUT = 'hop, skip, jump'
END
```

```text
hop, skip, jump
```

A program is a list of statements, one to a line.
They run from the top to the bottom, and the program stops at the line that says `END`.

`OUTPUT` is a special variable: whatever is assigned to it is printed as a line.

Look at where the two lines start.
`END` starts in the first column of its line.
The statement does not: it has blanks in front of it, and these lessons use two.
The first column belongs to labels, which are names for places in a program, and `END` is one of them.

Every program needs its `END` line.
The lessons leave that line out from here on: add it when you try an example.

### Variables

```snobol4
  squares = 10
  player = 'Ada'
  OUTPUT = player
  OUTPUT = squares
```

```text
Ada
10
```

`squares = 10` is an assignment: it gives a value to a variable.
The `=` needs a blank on each side.

A variable is created the first time it is used.
There are no declarations, and a variable can hold any kind of value: an integer now, a string a moment later.

An integer is written with digits.
A string is written between single quotes or between double quotes, so a string that holds one kind of quote can be written between the other kind.

A name starts with a letter, and may go on with letters, digits, dots, and underscores: `squares`, `next_player`, and `input.minutes` are all names.
The names that SNOBOL4 itself provides, such as `OUTPUT`, are written in capital letters.
Write the names that you make up in small letters, and spell each one the same way every time.

### Arithmetic

```snobol4
  hop = 2
  jump = 5
  OUTPUT = 3 * hop + jump
  OUTPUT = 3 * (hop + jump)
```

```text
11
21
```

The operators `+`, `-`, `*`, and `/` work on integers, and `**` raises to a power.
Multiplication and division are done before addition and subtraction, and parentheses change the order.
So three hops and a jump are worth 11 points, and three times a hop and a jump are worth 21.

Each of these operators needs a blank on each side, as `=` does.
`2+3` is an error, and a program with an error like that does not start.

### Joining strings

```snobol4
  player = 'Ada'
  OUTPUT = 'Well done, ' player '!'
```

```text
Well done, Ada!
```

To join two values, write them side by side with a blank between them.
This is called concatenation, and SNOBOL4 has no operator sign for it: the blank does the work.

A number in a concatenation turns into a string by itself.
Arithmetic is done before concatenation, so a sum among the pieces needs no parentheses.

```snobol4
  hops = 3
  jumps = 4
  OUTPUT = hops ' hops and ' jumps ' jumps make ' hops + jumps ' moves'
```

```text
3 hops and 4 jumps make 7 moves
```

### The null string

A variable that has never been given a value holds the null string, the string with no characters in it.
An assignment with nothing after the `=`, such as `player =`, gives the null string back to a variable.
Joining the null string to something changes nothing.

### Comments and long statements

A `*` in the first column makes the whole line a comment.
A `+` in the first column makes the line a continuation of the statement before it, which is how a statement that is too long for one line goes on.

```snobol4
*  The players of this round.
  OUTPUT = 'Ada, Ben, and Cleo play hopscotch '
+ 'on a court of ten squares.'
```

```text
Ada, Ben, and Cleo play hopscotch on a court of ten squares.
```

### Labels and gotos

A label is a name for a place in a program.
It starts in the first column, on a line of its own or in front of a statement.

A statement can end with a goto: a colon, and then a label in parentheses.
The colon needs a blank in front of it.
When the statement has run, the program goes on at the label, not at the next line.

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

Gotos have a lesson of their own later on.
For now it is enough to recognize one when you see it.

### Mistakes that give no error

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

The second `OUTPUT` statement has a blank in front of its `+` and none behind it.
The `+` then belongs to the `1`, two values stand side by side, and they are joined: `7` and `1` make `71`.

The third one has a spelling mistake.
`point` is a new variable, it holds the null string, and in a sum the null string counts as 0.

So when a result surprises you, look at the blanks and at the spelling first.

Other mistakes get a message of two lines: the first line names the file and the line, and the second says what went wrong.

### A solution on this track

Your solution to an exercise is a file of statements that ends with `END`, but it does not run by itself.
The tests read the file, and run its statements once for each test.

Before each run, the tests put the data of the test in variables whose names start with `input.`, such as `input.minutes`, and the name of the task in the variable `property`.
Your statements leave their answer in the variable `result`, which may hold an integer or a string and nothing else.
Hello World wrote `RESULT`, which is the same variable: the tests run with a setting in which capital and small letters are the same in a name.

The file you start from is called a stub.
Near its top stands `:($property)`, a goto to the label whose name is in `property`, so each test runs one section of the file.
A section starts at its label and ends with `:(done)`, and `done` is the label on the line above `END`.
No statement of yours may go to `END` itself: that ends the tests as well, and they stop without their last line, the one that counts them.

Four things about the tests are good to know from the start.

- Your variables keep their values from one test to the next, and so does `result`.
  Give a variable its first value in the section that uses it, and do not count on it holding the null string.
- The tests keep values of their own in the variables `expected`, `description`, and `null`, and in variables whose names start with `test`.
  Do not use those names, and do not use `compiled`, `cmprep`, or `nextword` either, which belong to the tests too.
- A test that fails does not show the answer it got.
  To see it, put `OUTPUT = result` on a line of its own under the label `done`: the answer is printed above the line of its test.
- On your own computer, a statement that is not written by the rules shows as `Undefined or erroneous goto` at a line of `test.sno`, before the first test.
  Then `snobol4 -n lasagna.sno`, with the name of your file, shows the statement and a mark under the place.

[basics-goto]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/basics-goto-light.svg
[basics-goto-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/basics-goto-light.svg#f0
