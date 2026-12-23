# Instructions

The wire has been ticking all morning, and the clerk of the small telegram office is alone at the counter.
In this exercise you are going to write some code for the clerk.

A telegram is a short message that is sent by wire and delivered by hand.
It is written in capital letters, and because every word costs money, people keep it short.
The word `STOP` is used in place of a period.

The clerk sorts the telegrams as they come in, and wants your help in recognizing a few kinds.

In every section, the variable `input.telegram` holds the text of a telegram.
Five of the tasks ask a question about it, and want the string `yes` or the string `no` in `result`.
Task 4 wants the name of a tray.

## 1. Check if a telegram is for a celebration

Telegrams for a celebration are delivered on decorated paper.
In the section `is_celebration`, answer whether the telegram has `BIRTHDAY`, `WEDDING`, or `ANNIVERSARY` in it.

| `input.telegram` | `result` |
| --- | --- |
| `MANY HAPPY RETURNS ON YOUR BIRTHDAY STOP` | `yes` |
| `MANY THANKS FOR THE BOOK STOP` | `no` |

## 2. Check if a telegram announces a weekend visit

The office is closed at the weekend, so a telegram about a visit on those days must go out today.
In the section `is_weekend_visit`, answer whether the telegram has `ARRIVING` followed, after one blank, by `SATURDAY` or `SUNDAY`.

| `input.telegram` | `result` |
| --- | --- |
| `AUNT ARRIVING SUNDAY STOP` | `yes` |
| `AUNT ARRIVING FRIDAY LEAVING SUNDAY STOP` | `no` |

## 3. Check if a telegram books a room

The guest house next door gets its bookings by telegram.
A booking names the first and the last day of a stay, with `TO` between them and one blank on each side of it.
The days are `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`, `SATURDAY`, and `SUNDAY`.
In the section `books_a_stay`, answer whether the telegram has a day, `TO`, and a day in it.

| `input.telegram` | `result` |
| --- | --- |
| `ROOM WANTED TUESDAY TO FRIDAY STOP` | `yes` |
| `COMING TO TOWN FRIDAY STOP` | `no` |

## 4. Choose a tray

The clerk has three trays.
A telegram that starts with `URGENT` goes into the tray `rush`.
Any other telegram that ends with `STOP` is complete, and goes into the tray `post`.
What is left was cut off on the wire, and goes into the tray `back`, to be asked for again.
In the section `tray`, assign to `result` the name of the tray.

| `input.telegram` | `result` |
| --- | --- |
| `URGENT SEND DOCTOR` | `rush` |
| `SHIP SAILS AT DAWN STOP` | `post` |
| `SHIP SAILS AT DAWN STOP BRING` | `back` |

## 5. Check if a telegram is a distress call

A distress call is `SOS`, `MAYDAY`, or `HELP`, and nothing else.
In the section `is_distress_call`, answer whether the telegram is one.

| `input.telegram` | `result` |
| --- | --- |
| `SOS` | `yes` |
| `MAYDAY` | `yes` |
| `SOS STOP` | `no` |
| `SEND HELP` | `no` |

## 6. Check if somebody is ill

A telegram that says somebody is ill goes to the doctor as well.
In the section `is_sick_call`, answer whether the telegram has the word `ILL` in it, as a word of its own.
The letters are also in `WILL` and in `VILLAGE`, and those do not count.
A word of its own has a blank or the start of the telegram in front of it, and a blank or the end of the telegram behind it.

| `input.telegram` | `result` |
| --- | --- |
| `MOTHER ILL COME HOME STOP` | `yes` |
| `WILL ARRIVE TUESDAY STOP` | `no` |
| `FATHER VERY ILL` | `yes` |
