# Hints

## General

- An element is written with square brackets: `hook[7]`.
- The number in the brackets can be a variable, also one that holds digits from a match.
- A statement that asks for an element beyond the end of the array fails, and so does one that assigns to it.
- Give your counters and lists their first values in each section: variables keep their values from one test to the next.
- Every label in the file must be different, so give the labels of each section and each function names of their own.
- The tutorial has a section on [arrays][arrays].

## 1. Hang up what is there, and answer a ticket

- `ARRAY(8)` makes the rack.
- Join a semicolon to the end of `input.rack`, and take one thing off its front at a time.
- A thing may be two words, so a blank does not end it: the digits do.
- What stands in front of the digits ends with a blank, which does not belong to the thing.
- What happens when a statement assigns to a hook that the rack does not have?
- In `claim`, fetch the element in a statement of its own.
- When that statement fails, there is no such hook; when it succeeds, the hook may still be empty.

## 2. List the rack

- Inside the function, the parameter is the caller's array.
- Name the counter after the closing parenthesis of the prototype, so that it starts as the null string at every call.
- Fetch the element in a statement of its own, and leave the loop when that statement fails.
- A guarded assignment adds a hook to the list only when something hangs on it.
- Put a semicolon behind every thing, and take the last one off at the end.

## 3. Let two things change places

- Keep what hangs on one hook in a variable of your own while you move the other.
- Each of the three statements names an element, and a statement that names an element that is not there fails.
- A goto on the statements that can fail takes care of a number that is not the number of a hook.

## 4. Take a thing in

- Walk along the hooks until you fetch an empty one.
- When the fetch fails, every hook has been tried: leave through `FRETURN`.
- An element can stand on the left of an assignment, and the caller sees the change.
- The value of the function is the number of the hook.

[arrays]: https://www.regressive.org/snobol4/docs/burks/tutorial/ch5.htm#5.4
