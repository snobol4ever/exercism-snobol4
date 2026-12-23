# Instructions

It is August, half the village is at the seaside, and the postcards are coming in.
In this exercise you are going to help the editor of the village newsletter.

Every summer the newsletter prints the postcards that people on holiday send home.
A card starts with `Dear`, a name, and a comma, goes on with a few sentences, and may end with the name of the sender.

```text
Dear Ben, the sea is cold! We swim every day. Home in 12 days. Ada
```

The editor wants a few things from each card before it is printed.

In every section, the variable `input.card` holds the text of a card.

## 1. Find the mood of the card

The editor judges the mood of a card by the mark at the end of its first sentence.
In the section `mood`, assign to `result` the first `.`, `!`, or `?` on the card, or `none` when the card has none of them.

| `input.card` | `result` |
| --- | --- |
| `Dear Ben, the sea is cold! We swim every day. Ada` | `!` |
| `Dear Ada, is it warm at home? Ben` | `?` |

## 2. Find what the press cannot print

The printing press has the letters, the digits, the blank, and the marks `.`, `,`, `!`, and `?`.
In the section `stray`, assign to `result` the first character on the card that the press does not have, or `none` when it has them all.

| `input.card` | `result` |
| --- | --- |
| `Dear Cleo, it rains & rains. Ben` | `&` |
| `Dear Ben, the sea is cold! Ada` | `none` |

## 3. Tell a long holiday from a short one

The page with the cards has a column for the length of the holiday, and the editor goes by the first number on the card.
In the section `stay`, assign to `result` the word `long` when that number is 8 or more, `short` when it is smaller, and `not said` when the card has no number.

| `input.card` | `result` |
| --- | --- |
| `Dear Ben, we swim every day. Home in 12 days. Ada` | `long` |
| `Dear Ada, here it snowed for 3 days. Ben` | `short` |
| `Dear Ben, the sea is cold! Ada` | `not said` |

## 4. Find the headline

The headline over a card is its first sentence.
It starts behind the comma of the greeting, where some people type one blank and some several, and it ends in front of the first `.`, `!`, or `?`.
In the section `headline`, assign to `result` the first sentence, without the blanks in front of it and without the mark at its end.
A card without a greeting has no headline: its answer is `none`.

| `input.card` | `result` |
| --- | --- |
| `Dear Ben, the sea is cold! We swim every day. Ada` | `the sea is cold` |
| `Dear Cleo,    it rains, and it rains. Ben` | `it rains, and it rains` |

## 5. Write the byline

Under the headline the newsletter says who wrote to whom, as in `Ada writes to Ben`.
The name of the reader stands between `Dear`, with its blank, and the comma.
A card is signed when its last word is a name: a blank, one capital letter, and then small letters, with nothing behind them.
A card that is not signed was written by `somebody`.
In the section `byline`, assign to `result` the sender, ` writes to `, and the reader.
Every card of this task starts with a greeting.

| `input.card` | `result` |
| --- | --- |
| `Dear Ben, the sea is cold! Ada` | `Ada writes to Ben` |
| `Dear Aunt Cleo, wish you were here.` | `somebody writes to Aunt Cleo` |

## 6. Find the second sentence

Under the byline the newsletter prints the sentence that follows the headline.
In the section `second`, assign to `result` the second sentence of the card, without the blanks in front of it and without the mark at its end, or `none` when the card has only one sentence.
A sentence ends with `.`, `!`, or `?`.

| `input.card` | `result` |
| --- | --- |
| `Dear Ben, the sea is cold! We swim every day. Ada` | `We swim every day` |
| `Dear Ada, wish you were here. Ben` | `none` |
