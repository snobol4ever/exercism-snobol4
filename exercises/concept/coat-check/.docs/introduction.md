# Introduction

## Arrays

An array is a row of boxes, each of which holds a value.
The boxes are numbered, and a program reaches one by its number.

### Making an array

The function `ARRAY` makes an array with as many elements as its argument says.
The elements are numbered from 1, and each one starts out holding the null string.
A hopscotch court has ten squares.

```snobol4
  court = ARRAY(10)
```

### The elements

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

### Beyond the ends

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

### A loop that ends by itself

That failure is the natural end of a loop over an array.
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

### Filling an array from a text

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

### One array, several names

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

[arrays-loop]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/arrays-loop-light.svg
[arrays-loop-steps]: https://raw.githubusercontent.com/exercism/snobol4/main/preview/img/flow/arrays-loop-light.svg#f0
