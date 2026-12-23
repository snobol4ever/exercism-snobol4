# Instructions

The curtain goes up at eight, and by half past seven the foyer is full of people with wet coats.
In this exercise you are going to mind the coats of the theater.

A guest hands over a coat, a hat, or an umbrella.
You hang it on a hook, and the guest gets a ticket with the number of that hook.
The rack has eight hooks, numbered from 1 to 8.

The tests hand you what hangs on the rack when the evening starts, as one string in the variable `input.rack`.
Each thing is given as what it is, a blank, and the number of its hook, and a semicolon stands between two things.
The things come in no particular order.

```text
scarf 5;raincoat 2;top hat 6
```

## 1. Hang up what is there, and answer a ticket

Every task needs the rack, so make it first.
In the upper part of the stub, above the goto that leads to the tasks, make an array of eight elements in the variable `hook`, and put each thing of `input.rack` in the element of its hook.
A thing whose number is not the number of a hook has been handed in by mistake: leave it out.

Then, in the section `claim`, the variable `input.ticket` holds the number on a ticket.
Assign to `result` what hangs on that hook.
When the hook is empty, assign `nothing on that hook`, and when the rack has no hook of that number, assign `no such hook`.

| `input.rack` | `input.ticket` | `result` |
| --- | --- | --- |
| `scarf 5;raincoat 2;top hat 6` | `6` | `top hat` |
| `scarf 5;raincoat 2;top hat 6` | `4` | `nothing on that hook` |
| `scarf 5;raincoat 2;top hat 6` | `9` | `no such hook` |

## 2. List the rack

At the end of the evening you want a list of what is still there, hook by hook.
Complete the function `listing` in the upper part of the stub.
It takes a rack, and returns its things in the order of the hooks, written as they are in `input.rack`: the thing, a blank, the number, with a semicolon between two things.
An empty hook is not on the list.

```snobol4
  OUTPUT = listing(hook)
```

```text
raincoat 2;scarf 5;top hat 6
```

## 3. Let two things change places

A long coat sweeps the floor, and you move it to a hook that is higher on the wall.
In the section `trade`, the variables `input.first` and `input.second` hold the numbers of two hooks.
Let what hangs on the two hooks change places.
Either hook may be empty, and when one of the numbers is not the number of a hook, nothing changes.
The last statement of the section is given: it shows the rack to the tests.

| `input.rack` | `input.first` | `input.second` | `result` |
| --- | --- | --- | --- |
| `scarf 5;raincoat 2;top hat 6` | `5` | `2` | `scarf 2;raincoat 5;top hat 6` |
| `scarf 5;raincoat 2;top hat 6` | `6` | `1` | `top hat 1;raincoat 2;scarf 5` |
| `scarf 5;raincoat 2;top hat 6` | `5` | `9` | `raincoat 2;scarf 5;top hat 6` |

## 4. Take a thing in

Complete the function `hang` in the upper part of the stub.
It takes a rack and a thing, hangs the thing on the first hook that is free, and returns the number of that hook, which goes on the ticket.
When no hook is free, the function fails.

```snobol4
  OUTPUT = hang(hook, 'umbrella')
  OUTPUT = listing(hook)
```

```text
1
umbrella 1;raincoat 2;scarf 5;top hat 6
```

The section `take_in` calls both functions for the tests: it shows the ticket, a colon, and the list, or the word `full` when your function fails.

| `input.rack` | `input.thing` | `result` |
| --- | --- | --- |
| `scarf 5;raincoat 2;top hat 6` | `umbrella` | `1: umbrella 1;raincoat 2;scarf 5;top hat 6` |
