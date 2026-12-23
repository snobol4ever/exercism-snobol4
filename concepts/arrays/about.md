# About

An array is a row of boxes, each of which holds a value.
The boxes are numbered, and a program reaches one by its number.

## Making an array

The function `ARRAY` makes an array with as many elements as its argument says.
The elements are numbered from 1, and each one starts out holding the null string.
A hopscotch court has ten squares.

```snobol4
  court = ARRAY(10)
```

## The elements

An element is written as the array followed by the number of the element in square brackets.
It is used like a variable: it can be assigned to, and it can stand in an expression.
The number in the brackets can be any expression.

Each player throws a stone on the court, and the square where it lands holds the name of the player.

```snobol4
  court = ARRAY(10)
  court[3] = 'Ada'
  court[7] = 'Ben'
  square = 3
  OUTPUT = court[square] ' is on square ' square ', and ' court[square + 4] ' is four squares ahead.'
```

```text
Ada is on square 3, and Ben is four squares ahead.
```

## Beyond the ends

Asking for an element that the array does not have is not an error.
It is a failure, like the failure of a predicate: the statement is given up, and a variable on its left keeps the value that it had.
An assignment to such an element fails in the same way.

```snobol4
  court = ARRAY(10)
  OUTPUT = court[11]
  court[11] = 'Cleo'  :S(skip)
  OUTPUT = 'The stone flew past the last square, and nothing was stored.'
skip
```

```text
The stone flew past the last square, and nothing was stored.
```

Neither of the two statements printed a complaint.
So a wrong number in the brackets does not announce itself: put a goto on the statement when it matters.

Two other mistakes do stop the program.
Brackets after a variable that holds no array, most often a name that is spelled wrong, give the error `Erroneous array or table reference`.
A word in the brackets, where a number belongs, gives `Illegal data type`.

## A loop that ends by itself

The failure beyond the end is the natural end of a loop over an array.
The loop needs no count of the elements: it runs until one is missing.
This one draws the court.

```snobol4
  court = ARRAY(10)
  court[3] = 'Ada'
  court[7] = 'Ben'
  court[8] = 'Cleo'
  row =
  square = 0
next  square = square + 1
  row = row '[' court[square] ']'  :S(next)
  OUTPUT = row
```

```text
[][][Ada][][][][Ben][Cleo][][]
```

When `square` reaches 11, `court[square]` fails, nothing is added to the row, and the loop ends.

The picture shows the same loop at work on a court of four squares.

[![The loop adds a pair of brackets to row for every square of the court. When square is 5 the court has no such element: the statement fails, nothing is added, and the loop is over.][arrays-loop]][arrays-loop-steps]

The goto of such a loop cannot tell why the statement failed.
So keep everything else that can fail out of the statement that ends the loop: fetch the element in a statement of its own, and test it in the next one.

```snobol4
  court = ARRAY(10)
  court[3] = 'Ada'
  court[7] = 'Ben'
  court[8] = 'Cleo'
  square = 0
  stones = 0
next  square = square + 1
  player = court[square]  :F(counted)
  stones = DIFFER(player) stones + 1  :(next)
counted  OUTPUT = stones ' stones lie on the court.'
```

```text
3 stones lie on the court.
```

With the test and the element in one statement, `stones = DIFFER(court[square]) stones + 1  :S(next)`, the loop would stop at square 1, which is empty, and count no stone at all.

## Filling an array from a text

The loop that takes a string apart can put each piece into its element.
Here every throw is the number of a square, a blank, and the name of a player.

```snobol4
  court = ARRAY(10)
  throws = '3 ADA;8 CLEO;7 BEN;'
next  throws ? POS(0) SPAN(&DIGITS) . square ' ' BREAK(';') . player ';' =  :F(filled)
  court[square] = player  :(next)
filled  OUTPUT = 'Square 7: ' court[7] ', square 8: ' court[8]
```

```text
Square 7: BEN, square 8: CLEO
```

`square` is a string of digits here, because it came out of a match, and the brackets take it as a number all the same.
A throw with a number beyond the last square would fail at the assignment, and the loop would go on with the next throw.

## One array, several names

An assignment does not copy an array.
After `other = court`, both variables name the same array, and a change made through one is seen through the other.
A function that is given an array works on the caller's array in the same way.

```snobol4
  DEFINE('sweep(squares)n')  :(sweep_end)
sweep  n = n + 1
  squares[n] =  :S(sweep)F(RETURN)
sweep_end
  court = ARRAY(10)
  court[3] = 'Ada'
  sweep(court)
  OUTPUT = 'Square 3 holds (' court[3] ') now.'
```

```text
Square 3 holds () now.
```

The function does not know how long the court is.
It empties square after square, and returns when an assignment fails.
So one function serves arrays of every length.

The function `COPY` makes a second array with the same contents.

```snobol4
  court = ARRAY(10)
  court[3] = 'Ada'
  twin = COPY(court)
  twin[3] = 'Ben'
  OUTPUT = court[3] ' and ' twin[3]
```

```text
Ada and Ben
```

The copy goes one level deep.
When an element holds another array, the copy holds that same array, not a copy of it.

## A first value for every element

A second argument of `ARRAY` gives every element its first value.

```snobol4
  court = ARRAY(10, '.')
  court[3] = 'A'
  court[7] = 'B'
  row =
  square = 0
next  square = square + 1
  row = row court[square]  :S(next)
  OUTPUT = row
```

```text
..A...B...
```

Two things about that argument are easy to get wrong.

It is a value, not a second length.
`ARRAY(3, 3)` is neither an error nor a square of nine: it is an array of three elements that each hold the number 3.

And it is one value, which every element holds.
When the value is itself an array, as in `ARRAY(2, ARRAY(10))`, both elements hold the same inner array, and a stone on the first court lies on the second too.
Fill an array of arrays element by element.

```snobol4
  yard = ARRAY(2)
  yard[1] = ARRAY(10)
  yard[2] = ARRAY(10)
  yard[1][3] = 'Ada'
  OUTPUT = 'First court (' yard[1][3] '), second court (' yard[2][3] ')'
```

```text
First court (Ada), second court ()
```

An element can hold any value: a number, a string, a pattern, or another array, and different elements of one array can hold different kinds of values.

## Other numbers, and more of them

The first argument can be a string that names the first and the last number, with a colon between them, when the numbering should not start at 1.

```snobol4
  hour = ARRAY('0:23')
  hour[0] = 'midnight'
  hour[12] = 'noon'
  OUTPUT = hour[0] ' and ' hour[12]
```

```text
midnight and noon
```

With a comma in the string, the array has two dimensions, or more, and an element is reached with as many numbers.
This hall has three rows of four seats.

```snobol4
  hall = ARRAY('3,4')
  hall[2,3] = 'Ada'
  OUTPUT = hall[2,3] ' sits in row 2 on seat 3.'
  OUTPUT = PROTOTYPE(hall)
```

```text
Ada sits in row 2 on seat 3.
3,4
```

`PROTOTYPE` gives back the string that describes how an array was made.

The comma inside the string makes dimensions, and the comma between two arguments gives a first value: `ARRAY('3,4')` and `ARRAY(3, 4)` are different arrays.

An element must be given as many numbers as the array has dimensions.
Two numbers in the brackets of an array with one dimension stop the program with the error `Incorrect number of arguments`.
One number in the brackets of `hall` only fails.

## Points to watch

- The size of an array is fixed when it is made, and there is no array without elements: `ARRAY(0)` is the error `Erroneous prototype`.
  For a collection that grows, or one whose keys are not numbers, use a table: see the [Tables][concept-tables] concept.
- Older programs write an element with angle brackets, `court<3>`.
  It means the same.
- An element has a name of its own, which a function can be handed: see "The name operator" in the [Indirection][concept-indirection] concept.
- On this track a solution cannot leave an array in `result`: the tests compare numbers and strings only.

[concept-tables]: /tracks/snobol4/concepts/tables
[concept-indirection]: /tracks/snobol4/concepts/indirection
[arrays-loop]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/arrays-loop-light.svg
[arrays-loop-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/arrays-loop-light.svg#f0
