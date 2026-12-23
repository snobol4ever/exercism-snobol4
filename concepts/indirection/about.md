# About

Every variable has a name, and a name is a string.
The operator `$`, written in front of a string, gives the variable that has that string as its name.
This is called indirect reference, or indirection: the program reaches a variable through a value, where until now it had to write the name down.
Labels and functions have names as well, and a program can reach them through a string in the same way.

This is not the `$` of the [Capturing][concept-capturing] concept.
That one stands between a pattern and a variable, with a blank on each side; this one stands directly in front of its string.

## A variable by its name

In a game of hopscotch a hop is worth 1 point, a skip 2, and a jump 3.

```snobol4
  hop = 1
  skip = 2
  jump = 3
  move = 'skip'
  OUTPUT = 'A ' move ' is worth ' $move '.'
  move = 'jump'
  OUTPUT = 'A ' move ' is worth ' $move '.'
```

```text
A skip is worth 2.
A jump is worth 3.
```

`move` holds the string `skip`, so `$move` is the variable `skip`.
When `move` holds another string, the same `$move` is another variable.

The words of a text can be names too.
This loop takes a round apart, move by move, and adds up what the moves are worth.

```snobol4
  hop = 1
  skip = 2
  jump = 3
  round = 'hop skip hop jump hop '
  score = 0
next  round ? POS(0) BREAK(' ') . move ' ' =  :F(show)
  score = score + $move  :(next)
show  OUTPUT = score
```

```text
8
```

[![Each time round, move holds the next word of the round, and $move is the variable that has that word as its name: hop, skip or jump. Its value is added to score.][indirection-score]][indirection-score-steps]

## Assigning through a name

`$` can stand on the left of an assignment too, and then the value goes into the variable that is named.
The points of each player are in a variable with the player's name, and the youngest player of the day gets two points on top.

```snobol4
  ada = 12
  ben = 9
  youngest = 'ben'
  $youngest = $youngest + 2
  OUTPUT = 'Ada ' ada ', Ben ' ben
```

```text
Ada 12, Ben 11
```

## Names that are made on the way

What follows the `$` can be an expression in parentheses, so a program can put a name together from parts.
That keeps two kinds of facts about the same words apart: the worth of a move is in the variable with its name, and how the move is made is in a variable with `feet_` in front of that name.

```snobol4
  hop = 1
  jump = 3
  feet_hop = 'one foot'
  feet_jump = 'both feet'
  move = 'jump'
  OUTPUT = 'A ' move ' is made on ' $('feet_' move) ' and is worth ' $move '.'
```

```text
A jump is made on both feet and is worth 3.
```

## Two steps

The value that is found through a name can be a name again, and a second `$` follows it.

```snobol4
  cook = 'Marta'
  today = 'cook'
  duty = 'today'
  OUTPUT = $duty
  OUTPUT = $$duty
```

```text
cook
Marta
```

`$duty` is the variable `today`, which holds `cook`, and `$$duty` is the variable `cook`.

## Which strings are names

Any string can be a name but one: the null string.
`$` of the null string stops the program with the error `Null string in illegal context`.
A variable that was never set holds the null string, so a name that may be missing is tested first.

```snobol4
  move =
  OUTPUT = DIFFER(move) $move
  OUTPUT = 'No move, and no error.'
```

```text
No move, and no error.
```

The second statement fails at `DIFFER`, before it comes to the `$`.

A name that is reached with `$` does not have to follow the rules for names in a program, so it can hold blanks or start with a digit.

```snobol4
  $'two words' = 'Any string is a name.'
  OUTPUT = $'two words'
  $7 = 'seven'
  OUTPUT = $'7'
```

```text
Any string is a name.
seven
```

A number after `$` is turned into a string first, so `$7` and `$'7'` are the same variable.

Spell a name in a string exactly as the program spells the variable.
CSNOBOL4 normally treats capital and small letters as the same in a name, also in one that `$` looks up, but that can be switched off, and then `$'HOP'` and the variable `hop` are two different things.

## Variables come into being

Like any other variable, one that is reached with `$` exists from the moment it is used, and holds the null string until something is assigned to it.
So `$` gives a program as many variables as it likes, under names that it learns while it runs.

That is also its danger.
A name that comes out of the data may be the name of one of the program's own variables.
The round below holds a word that is not a move, and the score should be 4.

```snobol4
  hop = 1
  jump = 3
  round = 'hop score jump '
  score = 0
next  round ? POS(0) BREAK(' ') . move ' ' =  :F(show)
  score = score + $move  :(next)
show  OUTPUT = score
```

```text
5
```

The word `score` reached the variable `score`, and the program added the score to itself.
When names are made from data, put a prefix of your own in front, so that no word of the data can be one of the program's names.
With the worth of the moves in `worth_hop` and `worth_jump`, and `score = score + $('worth_' move)` in the loop, the same round gives 4: the variable `worth_score` was never set, so it counts as 0.

SNOBOL4 programs kept the facts about words in variables like these before the language had tables.
A [table][concept-tables] is the better place for them: it holds values under keys of any kind, apart from the variables of the program.
What stays the work of `$` is the program's own things: a variable that is handed to a function, a label, a function.

## A name for a function

A function is given the values of its arguments.
It cannot tell which variable a value came from, so it cannot put a new value there.
Hand it the name, as a string, and it can: inside the function, `$` reaches the variable.

```snobol4
  DEFINE('add_to(basket,thing)')  :(add_to_end)
add_to  $basket = DIFFER($basket) $basket ', '
  $basket = $basket thing  :(RETURN)
add_to_end
  bag = 'bread'
  add_to('bag', 'milk')
  add_to('box', 'nails')
  add_to('bag', 'eggs')
  OUTPUT = 'bag: ' bag
  OUTPUT = 'box: ' box
```

```text
bag: bread, milk, eggs
box: nails
```

One function serves every list, also one that did not exist before: `box` came into being when the function assigned to it.

There is one name that such a function cannot be handed: the name of one of its own parameters or local variables.
While the function runs, that name stands for the function's variable, and the caller's variable of the same name is put aside.
After `basket = 'bread'`, the call `add_to('basket', 'milk')` leaves the caller's `basket` as it was: the milk went into the parameter, and was gone when the function returned.
Give the parameters of such a function names that no caller is likely to use.

## The name operator

The operator `.` in front of a variable gives its name, as a value that `$` accepts.
`add_to(.bag, 'milk')` does what `add_to('bag', 'milk')` does, and the `.` shows the reader that a name is meant and not a word.

Some variables have no name that can be written in quotes.
An array is a row of numbered variables, which the [Arrays][concept-arrays] concept describes, and its second element is written `shelf[2]`.
The string `'shelf[2]'` is not the name of that element: any string is a name, so it is only an ordinary variable with an odd name.
The `.` gives the element's real name.

```snobol4
  DEFINE('add_to(basket,thing)')  :(add_to_end)
add_to  $basket = DIFFER($basket) $basket ', '
  $basket = $basket thing  :(RETURN)
add_to_end
  shelf = ARRAY(3)
  add_to('shelf[2]', 'jam')
  OUTPUT = 'By its text: (' shelf[2] ')'
  add_to(.shelf[2], 'jam')
  add_to(.shelf[2], 'honey')
  OUTPUT = 'By its name: (' shelf[2] ')'
```

```text
By its text: ()
By its name: (jam, honey)
```

The `.` works in the same way on an element of a table and on a field of a record.
The name that it gives for those is not a string, but `$` takes it all the same.

For a plain variable the name is a string.
It is the name as CSNOBOL4 keeps it, which is in capitals unless capital and small letters are kept apart: `.bag` is the string `BAG`.
Under a `$` that makes no difference, but printed, compared, or used as the key of a table, `.bag` and `'bag'` are not the same.

## A function that gives back a variable

A function can give back a variable instead of a value.
It assigns a name to its own name, and leaves through `NRETURN` where another function leaves through `RETURN`.
The call then is that variable, and it can stand on the left of an assignment.

```snobol4
  DEFINE('pile(word)')  :(pile_end)
pile  pile = .short
  pile = GT(SIZE(word), 4) .long  :(NRETURN)
pile_end
  words = 'HOP HOOPS LOP LOOPS LOOP '
more  words ? POS(0) BREAK(' ') . word ' ' =  :F(show)
  pile(word) = pile(word) ' ' word  :(more)
show  OUTPUT = 'short:' short
  OUTPUT = 'long:' long
```

```text
short: HOP LOP LOOP
long: HOOPS LOOPS
```

The function decides which of two variables a word belongs to, and the statement that calls it only assigns.
On the right of the assignment the same call gives the value of that variable.

## A function by its name

`APPLY` calls the function whose name is in a string, with the arguments that follow the name.
It does for functions what `$` does for variables, and it takes the built-in functions as well as your own: after `action = 'SIZE'`, the call `APPLY(action, 'hop')` gives 3.

## A goto by name

A goto takes a `$` as well: `:($name)` goes to the label whose name is the string.
The string can be made on the way here too.

```snobol4
  move = 'skip'  :($('do_' move))
do_hop  OUTPUT = 'One foot, one square.'  :(over)
do_skip  OUTPUT = 'One foot, and one square is left out.'  :(over)
do_jump  OUTPUT = 'Both feet.'  :(over)
over
```

```text
One foot, and one square is left out.
```

A stub on this track starts with `:($property)`, which goes to the section that has the name of the property under test.

A goto to a label that does not exist stops the program with the error `Undefined or erroneous goto`.
A failure goto cannot catch that, because it is an error and not a failure.
When the name comes out of the data, ask first: the predicate `LABEL` succeeds when the program has a label of that name.

```snobol4
  DEFINE('describe(move)')  :(describe_end)
describe  LABEL('do_' move)  :F(do_what)
  :($('do_' move))
do_hop  describe = 'One foot, one square.'  :(RETURN)
do_jump  describe = 'Both feet.'  :(RETURN)
do_what  describe = 'That is not a move.'  :(RETURN)
describe_end
  OUTPUT = describe('jump')
  OUTPUT = describe('twirl')
```

```text
Both feet.
That is not a move.
```

`LABEL` is an addition of CSNOBOL4 and SPITBOL.

[concept-tables]: /tracks/snobol4/concepts/tables
[concept-arrays]: /tracks/snobol4/concepts/arrays
[concept-capturing]: /tracks/snobol4/concepts/capturing
[indirection-score]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/indirection-score-light.svg
[indirection-score-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/indirection-score-light.svg#f0
