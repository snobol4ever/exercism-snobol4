# Hints

## General

- `$` in front of a string gives the variable that has the string as its name.
- `input.party` holds a name, so `$input.party` is the variable of that subscriber.
- Every label in the file must be different, so give the labels of each section names of their own.
- The tutorial has a section on [indirect reference][indirect].

## 1. Find the other end of a call

- Give `result` the word `nobody` first, and change it in a statement that is guarded by `DIFFER`.
- `DIFFER` with one argument succeeds when the argument is not the null string.

## 2. Put a call through

- `$` can stand on the left of an assignment.
- Two assignments are needed, one for each end of the call.
- Test the variable of the wanted subscriber before you change anything, and leave the section by another way when it is not free.
- `board()` gives the board as a string, also for the answer that starts with `busy`.

## 3. Find out who answers at night

- A name can be put together in parentheses: `$('night_' 'doctor')` is the variable `night_doctor`.

## 4. Hang up

- Inside the function, `party` holds a name, and `$party` is the variable of that subscriber.
- That variable holds a name again: the name of the subscriber at the other end.
- A second `$` in front of the first follows that name, also on the left of an assignment.
- Set the far end free before the near end: once the near end is free, it no longer says who the far end is.
- `$` of the null string is an error, so leave the function at once when the line is free.

## 5. Close the exchange

- Join a blank to the end of the list, and take one name off its front at a time, as the Replacement concept shows.
- Call `hang_up` for each name.
- A subscriber on the list may have been set free already by the other end of the call: task 4 has taken care of that.

## 6. Answer each kind of call

- A goto can have a `$` inside its parentheses: `:($name)`.
- The name of the label can be put together in the same way as the name of a variable.
- The section needs one statement, and that statement can be a goto and nothing else.

[indirect]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch5.htm#5.1
