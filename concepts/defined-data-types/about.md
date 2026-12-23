# About

A SNOBOL4 program can define data types of its own.
A value of such a type is a record: a few fields, each with a name, that travel together as one value.

## Defining a type

The function `DATA` defines a type from a prototype string.
The prototype gives the name of the type and, in parentheses, the names of its fields.
Write it without blanks, like the prototype of `DEFINE`: a blank in it is an error.

```snobol4
  DATA('planet(called,moons)')
```

That one call makes three functions.
`planet` makes a new record, and its arguments become the fields, in the order of the prototype.
`called` and `moons` each take a record and give the value of that field.
A field and a variable may have the same name: they do not get in each other's way.

```snobol4
  DATA('planet(called,moons)')
  mars = planet('Mars', 2)
  OUTPUT = called(mars) ' has ' moons(mars) ' moons'
```

```text
Mars has 2 moons
```

A field that gets no argument holds the null string.

Printing a record does not show its fields: `OUTPUT = mars` prints only the name of the type, in capitals, `PLANET`.
A record cannot be joined to a string either: `'[' mars ']'` stops the program with the error `Illegal data type`.
A program that wants to see a record has a function that makes a string from the fields.

## Changing a field

A field function can also stand on the left of an assignment, and then it changes the field.

```snobol4
  DATA('planet(called,moons)')
  neptune = planet('Neptune', 14)
  moons(neptune) = moons(neptune) + 2
  OUTPUT = called(neptune) ' has ' moons(neptune) ' moons'
```

```text
Neptune has 16 moons
```

## One record, several names

A record is not copied when it is assigned to another variable or passed to a function.
Both names then stand for the same record, and a change made through one is seen through the other.
That is what lets a function change the record that it was given.

```snobol4
  DATA('planet(called,moons)')
  DEFINE('discover(world)')  :(discover_end)
discover  moons(world) = moons(world) + 1  :(RETURN)
discover_end
  neptune = planet('Neptune', 14)
  discover(neptune)
  discover(neptune)
  OUTPUT = moons(neptune)
```

```text
16
```

`COPY` makes a second record with the same fields, which can then be changed on its own.

```snobol4
  DATA('planet(called,moons)')
  earth = planet('Earth', 1)
  twin = COPY(earth)
  called(twin) = 'Tellus'
  OUTPUT = called(earth) ' and ' called(twin)
```

```text
Earth and Tellus
```

The copy goes one level deep: a field that holds another record holds that same record in the copy.

## The functions of a type

A type of your own brings nothing with it but its fields.
What can be done with its records is what the program's functions do with them.
A function can take records apart, and it can make a new one and give it back.

```snobol4
  DATA('player(called,points)')
  DEFINE('team(first,second)')  :(team_end)
team  team = player(called(first) ' and ' called(second), points(first) + points(second))  :(RETURN)
team_end
  DEFINE('show(who)')  :(show_end)
show  show = called(who) ': ' points(who)  :(RETURN)
show_end
  ada = player('Ada', 12)
  ben = player('Ben', 9)
  OUTPUT = show(ada)
  OUTPUT = show(team(ada, ben))
```

```text
Ada: 12
Ada and Ben: 21
```

## Comparing records

`IDENT` and `DIFFER` do not look inside a record.
Two records are the same only when they are one and the same record, and two records that were made apart differ, whatever their fields hold.

```snobol4
  DATA('planet(called,moons)')
  earth = planet('Earth', 1)
  again = earth
  other = planet('Earth', 1)
  OUTPUT = IDENT(earth, again) 'One record under two names.'
  OUTPUT = DIFFER(earth, other) 'Two records with the same fields.'
```

```text
One record under two names.
Two records with the same fields.
```

To compare what two records hold, compare their fields.

## Records that lead to records

A field can hold any value, and that includes another record.
A type with a field for the record that comes next makes a chain, which can be as long as you like.

A chain is built from its far end, and each new record is put in front of the chain that is there already.
The new record gets the chain so far as its last field.
Then the variable is given the new record, and so it holds the longer chain.
The null string is the chain without records, so one statement in a loop does all the building.

```snobol4
  DATA('port(town,onward)')
  towns = 'SOUTHEND MIDWAY NORTHPORT '
  route =
more  towns ? POS(0) BREAK(' ') . stop ' ' =  :F(sail)
  route = port(stop, route)  :(more)
sail  here = route
step  OUTPUT = DIFFER(here) town(here)  :F(ashore)
  here = onward(here)  :(step)
ashore
```

```text
NORTHPORT
MIDWAY
SOUTHEND
```

The town that was put in front last comes out first, and `route = onward(route)` takes it off the chain again.

The second loop follows the chain.
`here` steps from record to record through the field `onward`, and the null string in that field of the last record ends the loop.
The test stands in front of the field function, so the loop is safe on a chain without records too.

With two such fields a record can branch, and the records make a tree.
The program below hangs each new word in a tree, to the left of a word that it comes before in the alphabet and to the right of any other.
Reading the tree from left to right then gives the words in order.
Both functions call themselves, because every branch of a tree is a tree again.

```snobol4
  DATA('node(word,left,right)')
  DEFINE('insert(tree,text)')  :(insert_end)
insert  insert = IDENT(tree) node(text)  :S(RETURN)
  insert = tree
  LLT(text, word(tree))  :S(insert_left)
  right(tree) = insert(right(tree), text)  :(RETURN)
insert_left  left(tree) = insert(left(tree), text)  :(RETURN)
insert_end
  DEFINE('in_order(tree)')  :(in_order_end)
in_order  IDENT(tree)  :S(RETURN)
  in_order = in_order(left(tree)) word(tree) ' ' in_order(right(tree))  :(RETURN)
in_order_end
  words = 'PEAR FIG APPLE QUINCE LIME '
more  words ? POS(0) BREAK(' ') . fruit ' ' =  :F(show)
  root = insert(root, fruit)  :(more)
show  OUTPUT = TRIM(in_order(root))
```

```text
APPLE FIG LIME PEAR QUINCE
```

## Records in a table

A [table][concept-tables] with a record under each key is an index: the key finds the record, and the field functions take it from there.
A field of a record in a table can be changed where it is.

```snobol4
  DATA('planet(called,moons)')
  sky = TABLE()
  sky['Mars'] = planet('Mars', 2)
  sky['Neptune'] = planet('Neptune', 14)
  moons(sky['Neptune']) = moons(sky['Neptune']) + 2
  wanted = 'Neptune'
  OUTPUT = wanted ' has ' moons(sky[wanted]) ' moons'
```

```text
Neptune has 16 moons
```

## Choosing names

The functions that `DATA` makes are ordinary functions, and they take the place of any function that had the same name.
A variable of the same name is not touched, but a function is.
So do not give a type or a field the name of a function that the program still needs.
CSNOBOL4 normally treats capital and small letters as the same, and a field called `size` would then replace the built-in function `SIZE`, without a word of warning.
Other everyday words that are built-in functions are `value`, `item`, `date`, `time`, `label`, `file`, `field`, `table`, `set`, `log`, `delete`, `trim`, `reverse`, and `replace`.

Two types may have a field of the same name: the field function finds out which type of record it was given.

## The type of a value

`DATATYPE` gives the name of a value's type as a string, also for a record.
CSNOBOL4 in its usual setting keeps names in capitals, so for a planet it gives `PLANET`; when capital and small letters are kept apart it gives the name as the prototype spelled it.

A field function wants a record that has its field.
Given the null string, it stops the program with the error `Null string in illegal context`: that is the error you see when a chain is followed one step past its end.
Given anything else, such as a word or a record of another type, it stops the program with `Illegal data type`.

On this track a solution cannot leave a record in `result`, because the tests compare numbers and strings only.

## Define a type once

Each call of `DATA` makes a new type, even when the prototype is the same as before, and CSNOBOL4 allows 899 types in one run.
The next call stops the program with the error `Limit on defined data types exceeded`.
Call `DATA` in the part of a program that runs once, not inside a loop.

[concept-tables]: /tracks/snobol4/concepts/tables
