# Introduction

## Indirection

Every variable has a name, and a name is a string.
The operator `$`, written in front of a string, gives the variable that has that string as its name.
This is called indirect reference, or indirection: the program reaches a variable through a value, where until now it had to write the name down.

This is not the `$` of the Capturing concept.
That one stands between a pattern and a variable, with a blank on each side; this one stands directly in front of its string.

### A variable by its name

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
Spell the name in the string exactly as the program spells the variable.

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

### Assigning through a name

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

### Names that are made on the way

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

### Two steps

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

### The null string is not a name

Any string can be a name but one: the null string.
`$` of the null string stops the program with the error `Null string in illegal context`.
A variable that was never set holds the null string, so a name that may be missing is tested first: `DIFFER(move) $move` fails at `DIFFER`, before it comes to the `$`.

### A name for a function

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

### A goto by name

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

You have seen such a goto in every exercise so far: a stub starts with `:($property)`, which goes to the section that has the name of the property under test.
A goto to a label that does not exist stops the program with the error `Undefined or erroneous goto`, so every name that the program can make needs its label.

[indirection-score]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/indirection-score-light.svg
[indirection-score-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/indirection-score-light.svg#f0
