# Instructions

Every evening, before the gate of the animal park is locked, somebody has to walk round and count: nobody goes home until every pony and every goose is accounted for.
In this exercise you are going to write the functions that the park uses for this head count.
The keeper counts the animals, and she wants the count in good English: `1 pony`, `3 ponies`, `2 geese`, `no sheep`.

You have five tasks, and they make four functions.
Define the functions in the upper part of the stub.
The lower part of the stub, below the line of dashes, is where the tests call them: leave it as it is.

The first definition is laid out for you, so that only its body has to be completed.
Write the other three in the same way.
Until a function is defined, its tests stop with the error `Undefined function or operation`.

## 1. Make a plural by the rules

Complete the function `plural(word)`.
Its argument is the name of one animal, in small letters, and it returns the name for more than one.

- A word that ends in a consonant and a `y` gets `ies` in place of the `y`: `pony` gives `ponies`, but `monkey` gives `monkeys`.
- A word that ends in `s`, `x`, `ch`, or `sh` gets `es` at its end.
- Any other word gets an `s` at its end.

The vowels are `a`, `e`, `i`, `o`, and `u`, and every other letter is a consonant.

| Call | Value |
| --- | --- |
| `plural('cat')` | `cats` |
| `plural('pony')` | `ponies` |
| `plural('fox')` | `foxes` |
| `plural('ostrich')` | `ostriches` |

## 2. Look up the plurals that follow no rule

Some animals follow no rule.
The stub keeps them in the variable `odd_plurals`, each name followed by its plural and a comma.

```text
goose geese, dormouse dormice, mouse mice, sheep sheep, ox oxen, calf calves,
```

Define the function `odd_plural(word)`.
It returns the plural that the list gives for the word.
When the list does not have the word as the name of one animal, the function fails.

| Call | Outcome |
| --- | --- |
| `odd_plural('goose')` | `geese` |
| `odd_plural('mouse')` | `mice` |
| `odd_plural('fox')` | fails |
| `odd_plural('mice')` | fails |

## 3. Ask the list first

Change `plural(word)` so that it returns the plural from the list when there is one, and makes a plural by the rules only when `odd_plural` fails.

| Call | Value |
| --- | --- |
| `plural('goose')` | `geese` |
| `plural('sheep')` | `sheep` |
| `plural('lynx')` | `lynxes` |

## 4. Put a number in front

Define the function `counted(number,word)`.
It returns the number and the name as the keeper says them: the name of one animal after `1`, the plural after any larger number, and `no` with the plural when the number is 0.

| Call | Value |
| --- | --- |
| `counted(1, 'goose')` | `1 goose` |
| `counted(3, 'goose')` | `3 geese` |
| `counted(0, 'goose')` | `no geese` |

## 5. Tally the animals

On her round the keeper calls out every animal she sees, and a helper writes the names down as they come, with a blank between two names.

Define the function `tally(animals)`.
It returns the count of every kind of animal, in the order in which the kinds first come, with a comma and a blank between two counts.

| Call | Value |
| --- | --- |
| `tally('goose sheep goose pony goose sheep')` | `3 geese, 2 sheep, 1 pony` |
| `tally('ox fox ox')` | `2 oxen, 1 fox` |

The function needs two variables of its own: `kind`, for the kind of animal that it is counting, and `number`, for the count.
Make them local variables.
The program has variables called `kind` and `number` too: the lower part of the stub gives them values before it calls `tally`, and looks at them after the call.
A function must leave the variables of the program as they were.
