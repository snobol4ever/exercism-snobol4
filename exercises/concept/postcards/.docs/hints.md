# Hints

## General

- Each of the four functions takes a set of characters, written as a string.
- A capture can assign straight to `result`. A match that fails assigns nothing, so the answer for "not found" can be assigned first.
- `result` keeps its value from one test to the next, and so does every variable of yours. Give each a value in the section that uses it, whatever the card is.
- A section may hold several statements, and its last line, the one with the goto, stays where it is.
- The tutorial has a section on the [character pattern functions][functions]. It writes a match without the `?`.

## 1. Find the mood of the card

- `ANY` matches one character out of a set.
- The scanner finds the leftmost match, so a pattern that is not pinned finds the first mark on the card.

## 2. Find what the press cannot print

- `NOTANY` matches one character that is not in a set.
- Sets are joined like strings, and the keywords `&UCASE`, `&LCASE` and `&DIGITS` hold three of the sets you need.

## 3. Tell a long holiday from a short one

- `SPAN` matches a run of characters from a set, as long as it can be.
- Capture the number in a variable of your own, and compare it in a second statement.
- A captured number is a string of digits, and `GE` takes it as a number.

## 4. Find the headline

- The scanner finds the first comma on the card, which is the comma of the greeting.
- `SPAN(' ')` matches the blanks in front of the sentence, so that they are not captured.
- `BREAK` matches everything up to the next character of a set, and stops in front of it. Its set can hold several characters.

## 5. Write the byline

- Two matches do it, one pinned to the front of the card and one to its end.
- A name of the reader may be two words, so it is the comma that ends it, not a blank.
- The sender's name is one `ANY` and one `SPAN`, side by side. To capture what the two matched together, put them in parentheses.
- Give the sender the value `somebody` before the match that looks for a name.

## 6. Find the second sentence

- Describe the card from the left: the first sentence, its mark, the blanks, the second sentence.
- `BREAK` does not take the character it stops at: `ANY` with the same set takes it.
- The second sentence ends in front of a mark too, so it is one more `BREAK`.

[functions]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch4.htm#4.8.4
