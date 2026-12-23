# About

So far, every program in these lessons has had its text written into it.
A program that is put to work reads its text from outside, from the keyboard or from a file, and often writes a file of its own.

SNOBOL4 has no statements for reading and writing.
It has variables that are attached to a file: using the value of such a variable reads a line, and assigning to it writes one.

## Three variables that are ready

| Variable | What it does |
| --- | --- |
| `INPUT` | reads a line from the keyboard |
| `OUTPUT` | writes a line to the screen |
| `TERMINAL` | writes a line to the screen too, also when `OUTPUT` has been sent somewhere else |

The command line can put a file in the place of the keyboard or the screen: `snobol4 number.sno < kite.txt` lets `INPUT` read the file `kite.txt`, and `> list.txt` at the end sends what `OUTPUT` writes to the file `list.txt`.
`TERMINAL` is for a message to the person who runs the program, which should not get lost in such a file.

## INPUT

You know `OUTPUT`: whatever is assigned to it is printed as a line.
`INPUT` is its partner.
Whenever a statement uses the value of `INPUT`, a line is read, and that line is the value.

Each use reads the next line, and a line that has been read does not come back.
So the first thing to do with a line is to put it in a variable of your own.

When no line is left, `INPUT` fails, and the statement fails with it.
That failure is how a program finds the end of its data, and it is the natural end of a loop.

```snobol4
  count = 0
next  text = INPUT  :F(finished)
  count = count + 1
  OUTPUT = count ': ' text  :(next)
finished  OUTPUT = 'That was all.'
```

Here two lines are piped into the program in place of the keyboard.

```shell
printf 'hop skip jump\nhop hop\n' | snobol4 number.sno
```

```text
1: hop skip jump
2: hop hop
That was all.
```

At a keyboard, the key that ends the input is Control-D on most systems.
Started with the option `-r`, CSNOBOL4 lets `INPUT` read the lines that stand behind the `END` line of the program's own file, which is where the programs in old books keep their data.

An empty line is a line like any other: `INPUT` succeeds, and its value is the null string.
Only the end of the data is a failure, so let the goto find the end, and never the value.

## Reading a file

Suppose the file `kite.txt` holds a poem of four lines.

```text
High on the hill the kite flies free
Over the roofs and out to sea
Pull on the string and watch it climb
Still it is up at supper time
```

`INPUT` is also the name of a function, written with the parenthesis directly after the name.
It makes a variable of your own read from a file, in the way that `INPUT` reads from the keyboard.

```snobol4
  INPUT(.line, 20, , 'kite.txt')
```

The function has four arguments.

- `.line` is the variable that will do the reading.
  The dot in front makes it the name of the variable; without the dot, the value of `line` would be handed over.
  The [Indirection][concept-indirection] concept has more about names.
- `20` is the unit, a number that stands for the open file from here on.
  Any number from 1 to 256 will do, except 5 to 8, which are in use: 5 is the unit of `INPUT` and 6 that of `OUTPUT`.
  These lessons take 20.
- The third argument is for options and is left empty here, which is why two commas stand side by side.
- `'kite.txt'` is the name of the file, looked for in the folder in which the program is run.

The function is a predicate: it fails when the file cannot be opened, so give the statement a goto for that case.
Without the goto the program would go on, and its loop would read from an ordinary variable, which never fails, so the loop would never end.
After it, every use of `line` reads the next line of the file, and at the end of the file it fails.

```snobol4
  INPUT(.line, 20, , 'kite.txt')  :S(next)
  OUTPUT = 'There is no kite.txt here.'  :(over)
next  text = line  :F(closing)
  OUTPUT = '[' text ']'  :(next)
closing  ENDFILE(20)
over
```

```text
[High on the hill the kite flies free]
[Over the roofs and out to sea   ]
[Pull on the string and watch it climb]
[Still it is up at supper time]
```

The brackets show exactly what was read.
The end of a line in the file is not a part of the value, and a line may be as long as it likes.
`ENDFILE(20)` closes the file on unit 20 when the program is done with it.

## Blanks at the end of a line

Look at the second line.
Whoever typed the poem left three blanks after `sea`, and in the file nobody sees them.
A pattern that expects the line to end with a word would not match it.

The keyword `&TRIM` takes care of that.
While it is 1, the blanks at the end of every line that is read are dropped.
It starts at 0, and it works on `INPUT` as well as on a file.
This program reads two lines and prints the second.

```snobol4
  &TRIM = 1
  INPUT(.line, 20, , 'kite.txt')  :F(over)
  text = line
  text = line
  OUTPUT = '[' text ']'
  ENDFILE(20)
over
```

```text
[Over the roofs and out to sea]
```

## One line, one use

Each use of the variable reads a line, so a statement that uses it twice reads two lines.

```snobol4
  &TRIM = 1
  INPUT(.line, 20, , 'kite.txt')  :F(over)
  OUTPUT = SIZE(line) ' characters: ' line
  ENDFILE(20)
over
```

```text
36 characters: Over the roofs and out to sea
```

The number is the length of the first line, and the words are the second line.
Put the line in a plain variable first, as the loops of this lesson do with `text`, and work with that.

## Two reasons to fail

A statement that reads a line and matches it at once can fail for two reasons: the line does not match, or there is no line.
Its goto cannot tell which.
So the read and the match get a statement each.
This program prints the first line that has the word `string` in it.

```snobol4
  &TRIM = 1
  INPUT(.line, 20, , 'kite.txt')  :F(over)
next  text = line  :F(closing)
  text ? 'string'  :F(next)
  OUTPUT = text
closing  ENDFILE(20)
over
```

```text
Pull on the string and watch it climb
```

Written as the one statement `next  line ? 'string'  :F(next)`, the loop would never end for a word that is in no line: at the end of the file the read fails, and the goto sends the program back to read again.

## A loop inside a loop

The loop that takes a string apart, piece by piece, has its place inside the loop that reads the lines.
This program finds the longest word of the poem.

```snobol4
  &TRIM = 1
  INPUT(.line, 20, , 'kite.txt')  :F(over)
  longest =
next_line  text = line ' '  :F(closing)
next_word  text ? POS(0) BREAK(' ') . word ' ' =  :F(next_line)
  longest = GT(SIZE(word), SIZE(longest)) word  :(next_word)
closing  ENDFILE(20)
  OUTPUT = longest
over
```

```text
string
```

The statement at `next_line` reads a line and puts a blank behind it, so that the last word ends in a blank like the others.
When a line is used up, the inner loop fails and goes back for the next line.
When the file is used up, the read fails, and that ends the outer loop.
`string` and `supper` have six letters each, and the first one stays, because the guard asks for a word that is longer.

Most programs that work on text have this shape: read a line, take it apart, keep what is wanted, and report at the end.

## Closing, and starting again

Three functions end what `INPUT` began.

| Function | What it does |
| --- | --- |
| `ENDFILE(20)` | closes the file on unit 20; a read from it fails from then on |
| `REWIND(20)` | goes back to the first line of the file that is open on unit 20 |
| `DETACH(.line)` | sets the variable free: `line` is an ordinary variable again |

Closing a unit that is not open, or detaching a variable that is not attached, does nothing.
Opening a file again, with `INPUT` and its name, also starts at the first line, whether the unit was closed or not.

```snobol4
  INPUT(.line, 20, , 'kite.txt')  :F(over)
  text = line
  text = line
  REWIND(20)
  text = line
  OUTPUT = text
  ENDFILE(20)
  DETACH(.line)
  line = 'an ordinary variable again'
  OUTPUT = line
over
```

```text
High on the hill the kite flies free
an ordinary variable again
```

Without the `DETACH`, the last statement would print nothing: `line` would still try to read, from a unit that is closed, and fail.

## Writing a file

`OUTPUT` is a function as well, with the same four arguments.
It makes a variable write to a file: every value that is assigned to the variable becomes a line of the file.
A number is turned into a string on the way, as it is by `OUTPUT`.

```snobol4
  OUTPUT(.sheet, 21, , 'points.txt')  :F(over)
  sheet = 'Ada 7'
  sheet = 'Ben ' 2 + 3
  ENDFILE(21)
over
```

```shell
snobol4 points.sno
```

The program prints nothing, and the file `points.txt` holds two lines.

```text
Ada 7
Ben 5
```

The function fails when the file cannot be made.
A file of that name that was there before is emptied first.
With the option `'A'` as the third argument, the lines are added behind what the file holds: after `OUTPUT(.sheet, 21, 'A', 'points.txt')` and `sheet = 'Cleo 9'`, the file has three lines.

The lines are kept in memory for a while before they reach the file.
`ENDFILE` sends them on and closes the file, and so does the end of the program.
A program that wants to read what it has written closes the file first.

Assigning to the variable after its unit has been closed is an error, which ends the program.
With `sheet = 'Cleo 9'` as a fifth statement, behind the `ENDFILE`, the program above ends like this.

```text
points.sno:5: Error 33 in statement 5 at level 0
Output error
```

## From one file to another

With one variable that reads and one that writes, a program copies a file and changes it on the way.
Each file has a unit of its own.

```snobol4
  &TRIM = 1
  INPUT(.line, 20, , 'kite.txt')  :F(over)
  OUTPUT(.copy, 21, , 'loud.txt')  :F(over)
next  copy = REPLACE(line, &LCASE, &UCASE)  :S(next)
  ENDFILE(20)
  ENDFILE(21)
over
```

```shell
snobol4 loud.sno
```

The loop is one statement: it reads a line, turns it into capitals, and writes it.
When the read fails, nothing is written and the loop ends.
The first line of `loud.txt` is `HIGH ON THE HILL THE KITE FLIES FREE`.

## Points to watch

- `INPUT` is a variable, and `INPUT(` with its parenthesis is a function; the same goes for `OUTPUT`.
- Do not forget the dot in front of the variable.
- Keep away from the units 5 to 8.
- An attached variable reads at every use: copy the line into a plain variable, and detach the variable when the work is done.
- Test for the end of a file with the goto of the statement that reads, and never with the value that was read.
- `IO_FINDUNIT()` gives the number of a unit that is not in use.
  A [function][concept-functions] of your own that opens a file can ask for one, and need not hope that 20 is free.
- [CSNOBOL4's page on input and output][snobol4io] lists the other options, and the special names that stand for a pipe or a network connection.

## Files on this track

The tests run your solution once for each test, from its first line, in the folder of the exercise.
So a file of the exercise is opened by its plain name.

What one run leaves behind is still there in the next one.
A unit stays open at the place where the reading stopped, and a variable that reads a file goes on reading it.
Two habits keep the runs apart.

- Open the file at the top of the solution, so that every run starts at its first line.
- Before the solution ends, close the file and detach the variable.

The second habit matters more than it seems.
A variable that is still attached reads a line wherever its name is used, and that includes the statements of the tests, which have variables of their own: `text`, `first`, and `result` are three of them.
With `text` as the variable that reads, and no `DETACH`, the tests stop after the first one with `Undefined or erroneous goto` at a line of `test.sno`: their own `text` has read a line of your file.

There is no keyboard under the tests: `INPUT` fails at once.
What a solution prints with `OUTPUT` is shown with the result of the test, which makes it the way to look at what was read.
A solution does not write files: the tests do not look at them, and the answer goes in `result`.

[concept-functions]: /tracks/snobol4/concepts/functions
[concept-indirection]: /tracks/snobol4/concepts/indirection
[snobol4io]: https://www.regressive.org/snobol4/csnobol4/curr/doc/snobol4io.1.html
