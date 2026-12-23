# Introduction

## Input and Output

So far, every program in these lessons has had its text written into it.
A program that is put to work reads its text from outside: from the keyboard, or from a file.

### INPUT

You know `OUTPUT`: whatever is assigned to it is printed as a line.
`INPUT` is its partner.
Whenever a statement uses the value of `INPUT`, a line is read from the keyboard, and that line is the value.

Each use reads the next line, and a line that has been read does not come back.
So the first thing to do with a line is to put it in a variable of your own.

When no line is left, `INPUT` fails, and the statement fails with it.
That failure is how a program finds the end of its data, and it is the natural end of a loop.

An empty line is a line like any other: `INPUT` succeeds, and its value is the null string.
Only the end of the data is a failure, so let the goto find the end, and never the value.

### Reading a file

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
- `20` is the unit, a number that stands for the open file from here on.
  Any number from 1 to 256 will do, except 5 to 8, which are in use: 5 is the unit of `INPUT` and 6 that of `OUTPUT`.
  These lessons take 20.
- The third argument is for options and is left empty here, which is why two commas stand side by side.
- `'kite.txt'` is the name of the file.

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
`ENDFILE(20)` closes the file on unit 20 when the program is done with it.

### Blanks at the end of a line

Look at the second line.
Whoever typed the poem left three blanks after `sea`, and in the file nobody sees them.
A pattern that expects the line to end with a word would not match it.

The keyword `&TRIM` takes care of that.
While it is 1, the blanks at the end of every line that is read are dropped.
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

### One line, one use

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

### A loop inside a loop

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

### Closing, and starting again

Three functions end what `INPUT` began.

| Function | What it does |
| --- | --- |
| `ENDFILE(20)` | closes the file on unit 20; a read from it fails from then on |
| `REWIND(20)` | goes back to the first line of the file that is open on unit 20 |
| `DETACH(.line)` | sets the variable free: `line` is an ordinary variable again |

Closing a unit that is not open, or detaching a variable that is not attached, does nothing.
Opening a file again, with `INPUT` and its name, also starts at the first line, whether the unit was closed or not.

A variable stays attached when its unit is closed.
It still tries to read at every use, and fails, until `DETACH` sets it free.

### Files on this track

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
