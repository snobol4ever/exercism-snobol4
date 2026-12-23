# Instructions

It is four o'clock, Ada's grandmother has come to tea, and the kettle is on.
Grandmother can tell at the first sip when the water was not right, so today nothing is left to guesswork.
The kettle has a thermometer, and in this exercise you are going to write the statements that read it.

`input.degrees` holds the heat of the water in degrees Celsius.
Every answer is a word, and it goes in `result`.

The sections of the stub are empty.
Write your statements between the label of a section and its line with the goto: a section may hold as many statements as it needs.

## 1. Say what is in the kettle

Water is ice at 0 degrees and below, and steam at 100 degrees and above.
In the section `state`, assign to `result` the word `ice`, `water`, or `steam`.

| `input.degrees` | `result` |
| --- | --- |
| `-5` | `ice` |
| `20` | `water` |
| `100` | `steam` |

## 2. Decide when to pour the green tea

Green tea turns bitter in water that is too hot, and stays thin in water that is too cool.
It wants water of 70 to 80 degrees.
In the section `green_tea`, assign `pour` when the water is 70 degrees or more and 80 degrees or less, and `wait` when it is not.

| `input.degrees` | `result` |
| --- | --- |
| `75` | `pour` |
| `90` | `wait` |

## 3. Switch the kettle off

The kettle switches itself off when the water boils, which is at 100 degrees or more.
It also switches itself off when it is empty, and when somebody opens its lid.

`input.cups` holds the number of cups of water in the kettle, and `input.lid` holds the word `open` or the word `shut`.
In the section `switch`, assign `off` when any one of the three reasons holds, and `on` when none does.

| `input.degrees` | `input.cups` | `input.lid` | `result` |
| --- | --- | --- | --- |
| `60` | `3` | `shut` | `on` |
| `60` | `0` | `shut` | `off` |
| `60` | `3` | `open` | `off` |

## 4. Read the dial

The newer kettles have a dial on which the heat that is wanted can be set.
`input.dial` holds what the dial says: a number of degrees, such as `80`, or a word, such as `boil` or `max`.
Every word asks for 100 degrees.
In the section `dial`, assign `ready` when the water is at least as hot as the dial asks, and `heating` when it is not.

| `input.degrees` | `input.dial` | `result` |
| --- | --- | --- |
| `85` | `80` | `ready` |
| `95` | `boil` | `heating` |
| `100` | `max` | `ready` |

## 5. Pour the first cup

The guests are served in the order of the alphabet.
Every name is written with one capital letter, the first.
`input.guest` and `input.other` hold the names of two guests.
In the section `first_cup`, assign to `result` the name of the one who gets the first cup.

| `input.guest` | `input.other` | `result` |
| --- | --- | --- |
| `Ben` | `Ada` | `Ada` |
