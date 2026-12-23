# Hints

## General

- Write a value or an expression after the `=` of a statement, before its goto.
- Keep at least one blank between your expression and the colon of the goto.
- Put a blank on each side of every `+`, `-`, and `*`.
- When an answer is wrong and there is no message, look for a blank that is missing behind an operator, and for a name that is spelled in two ways.
- Do not call a variable of your own `expected`: the tests use that name.
- The tutorial explains [simple operators][operators] and [variables][variables].

## 1. Define the expected oven time in minutes

- The statement to complete is the first one of the file, above `:($property)`.
- An integer is written with digits, such as `40`.

## 2. Calculate the remaining oven time in minutes

- `oven_minutes` holds the oven time of the cookbook.
- Subtract with the `-` operator.
- The name of the other variable is `input.minutes`: the dot is part of the name.

## 3. Calculate the preparation time in minutes

- Multiply with the `*` operator.

## 4. Calculate the total working time in minutes

- Multiplication is done before addition, so the expression needs no parentheses.

## 5. Write the message for the oven's display

- Values written side by side, with a blank between them, are joined.
- Arithmetic is done before joining.
- The blanks inside the message have to be inside the quotes.
- The first piece of the message holds an apostrophe, so it cannot stand between single quotes.

[operators]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch1.htm#1.2
[variables]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch1.htm#1.3
