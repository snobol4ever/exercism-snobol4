# Introduction

## Defined Data Types

A SNOBOL4 program can define data types of its own.
A value of such a type is a record: a few fields, each with a name, that travel together as one value.

### Defining a type

The function `DATA` defines a type from a prototype string.
The prototype gives the name of the type and, in parentheses, the names of its fields.
Write it without blanks, like the prototype of `DEFINE`.

The call `DATA('planet(called,moons)')` makes three functions.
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

### Changing a field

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

### Records and functions

A record is not copied when it is assigned to another variable or passed to a function.
The function works on the very record that it was given, so a change that it makes is still there after it returns.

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

### Records that lead to records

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

The town that was put in front last comes out first.

The second loop follows the chain.
`here` steps from record to record through the field `onward`, and the null string in that field of the last record ends the loop.
The test stands in front of the field function, because a field function that is given the null string stops the program with the error `Null string in illegal context`.
