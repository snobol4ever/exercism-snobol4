# Instructions

"Number, please?"
In this exercise you are going to work the switchboard of a small town, in the days when an operator connected every telephone call by hand.

The town has six subscribers.
The stub keeps a variable for each of them, with the subscriber's name: `bakery`, `doctor`, `inn`, `mill`, `school`, and `station`.
The variable holds the subscriber at the other end of the call, and the null string when the line is free.

When a test starts, two calls are going on.

| Variable | Holds |
| --- | --- |
| `bakery` | the null string |
| `doctor` | `mill` |
| `inn` | `station` |
| `mill` | `doctor` |
| `school` | the null string |
| `station` | `inn` |

The stub sets these variables again at the start of every test.
It also has a function, `board`, which makes one line of the whole board, with a `-` for a line that is free.

```text
bakery: -, doctor: mill, inn: station, mill: doctor, school: -, station: inn
```

## 1. Find the other end of a call

In the section `talking_to`, the variable `input.party` holds the name of a subscriber.
Assign to `result` the subscriber at the other end of the call, or the word `nobody` when the line is free.

| `input.party` | `result` |
| --- | --- |
| `doctor` | `mill` |
| `bakery` | `nobody` |

## 2. Put a call through

In the section `connect`, the subscriber `input.caller` asks for the subscriber `input.wanted`.
Put each of the two in the variable of the other.
The line of the caller is always free.
The last statement of the section is given: it shows the board to the tests.
When the wanted subscriber is talking already, leave the board as it is, and assign to `result` the word `busy`, a semicolon, a blank, and the board.

| `input.caller` | `input.wanted` | `result` |
| --- | --- | --- |
| `bakery` | `school` | `bakery: school, doctor: mill, inn: station, mill: doctor, school: bakery, station: inn` |
| `bakery` | `doctor` | `busy; bakery: -, doctor: mill, inn: station, mill: doctor, school: -, station: inn` |

## 3. Find out who answers at night

At night nobody is in, and someone else answers for each subscriber.
The stub keeps that list in variables whose names start with `night_`: the variable `night_doctor` holds `nurse`.

In the section `night`, assign to `result` whoever answers at night for the subscriber `input.party`.

| `input.party` | `result` |
| --- | --- |
| `doctor` | `nurse` |

## 4. Hang up

A call ends when one of the two hangs up, and then both lines are free.
Complete the function `hang_up` in the upper part of the stub.
It takes the name of a subscriber, and sets free the line of that subscriber and the line at the other end.
When the line of the subscriber is free already, the function changes nothing.
It does not have to return a value.

```snobol4
  hang_up('doctor')
  OUTPUT = board()
```

```text
bakery: -, doctor: -, inn: station, mill: -, school: -, station: inn
```

The section `receiver_down` calls your function for the tests.
It calls it twice for the same subscriber, so the second call finds a line that is free already.

## 5. Close the exchange

At ten in the evening the operator goes home, and the calls that are still going on are cut off.
In the section `closing`, the variable `input.parties` holds the names of some subscribers, with a blank between them.
Hang up for each of them, in the order of the list.
The last statement of the section is given here too.

| `input.parties` | `result` |
| --- | --- |
| `doctor inn` | `bakery: -, doctor: -, inn: -, mill: -, school: -, station: -` |
| `bakery station` | `bakery: -, doctor: mill, inn: -, mill: doctor, school: -, station: -` |

## 6. Answer each kind of call

The operator has a fixed answer for each kind of call.
The answers are in the stub, each in a statement with a label that starts with `ring_`: `ring_local`, `ring_trunk`, `ring_fire`, and `ring_telegram`.

In the section `ring`, the variable `input.kind` holds the kind of the call: `local`, `trunk`, `fire`, or `telegram`.
Go to the statement with the answer for that kind.

| `input.kind` | `result` |
| --- | --- |
| `local` | `Connecting you now.` |
