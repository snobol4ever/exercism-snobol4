# Instructions

Cleo is nine today, and the garden is full of hidden cards.
In this exercise you are going to write some code for the scavenger hunt at her birthday party.

The hunt is a trail of clues.
Each clue is a card that is hidden at some place in the garden, and the hint that is written on it tells the children where to look for the next card.
You keep track of the cards with a data type of your own.

Define the type and the four functions in the upper part of the stub.
The lower part of the stub calls them for the tests: leave it as it is.

## 1. Define the clue

Define a data type `clue` with three fields, in this order: `place`, `hint`, and `next`.
The place is where the card is hidden, the hint is what is written on it, and `next` is the card that the hint leads to.

```snobol4
  card = clue('the bird bath', 'Look where the letters land.')
  OUTPUT = place(card)
```

```text
the bird bath
```

## 2. Describe a clue

For your own list you want every card on one line.
Define a function `describe` that takes a card and returns its place, a colon, a blank, and its hint.

```snobol4
  card = clue('the bird bath', 'Look where the letters land.')
  OUTPUT = describe(card)
```

```text
the bird bath: Look where the letters land.
```

## 3. Hide a clue somewhere else

It looks like rain, and some of the cards have to move to a dry place.
Define a function `move` that takes a card and a place, and changes the place of that card.
It does not have to return a value.

```snobol4
  card = clue('the bird bath', 'Look where the letters land.')
  move(card, 'the porch')
  OUTPUT = describe(card)
```

```text
the porch: Look where the letters land.
```

## 4. Lay the trail

A trail is laid from its far end.
You hide the treasure first, then the card that leads to the treasure, then the card that leads to that card, and the card that you hide last is the one that the children get first.

Define a function `lay_trail` that takes the places in the order in which you hide the cards, as one string with semicolons between them, and returns the card that the children get first.

```text
the shed;the oak tree;the mailbox;the bird bath
```

The function writes the hints itself.
The card at the first place of the string is the one at the treasure, and its hint is `The treasure is here.`
The hint of every other card is `Go to`, a blank, the place of the card that it leads to, and a period.

```snobol4
  card = lay_trail('the shed;the oak tree;the mailbox;the bird bath')
  OUTPUT = describe(card)
  OUTPUT = describe(next(card))
```

```text
the bird bath: Go to the mailbox.
the mailbox: Go to the oak tree.
```

## 5. Walk the trail

Before the party starts you walk the whole trail once, to see that no card is missing.
Define a function `trail` that takes the first card and returns the places of all the cards from there to the end of the trail, in order, with ` > ` between them.
The last card of a trail is the one that has no next card.

```snobol4
  card = lay_trail('the shed;the oak tree;the mailbox;the bird bath')
  OUTPUT = trail(card)
```

```text
the bird bath > the mailbox > the oak tree > the shed
```
