# Instructions

Last week a set of nesting dolls left the toy maker's shop with one doll missing, and nobody noticed until the customer came back.
In this exercise you are going to write some code for the toy maker, who carves the dolls and now wants every set checked.

A nesting doll is hollow and opens in the middle, and inside it sits a smaller doll, which opens in the same way.
Each doll has its name written inside its lid.
The toy maker keeps a record of every set, and writes a doll as a pair of square brackets around its name and whatever is inside it.

```text
[Olga[Ana[Mia]]]
```

This is a set of three dolls: Olga holds Ana, and Ana holds Mia.

In every section, the variable `input.dolls` holds a record.

## 1. Name the smallest doll

In a plain set, each doll holds one smaller doll or none.
In the section `smallest`, assign to `result` the name of the smallest doll, the one that holds no other.
The record must be a plain set in which every doll has a name of one or more letters right behind its opening bracket: when it is not, assign the word `none`.

| `input.dolls` | `result` |
| --- | --- |
| `[Olga[Ana[Mia]]]` | `Mia` |
| `[Vera]` | `Vera` |
| `[Olga[Ana[Mia]]` | `none` |
| `[Vera[]]` | `none` |

## 2. Check a family set

The grandest sets are family sets, in which a doll may hold several dolls side by side, and each of those may hold more.

```text
[Olga[Ana][Vera[Mia]]]
```

Olga holds Ana and Vera, and Vera holds Mia.

In the section `is_family`, assign the word `yes` to `result` when the record is one doll with any number of dolls inside it, arranged in this way and each with its name, and the word `no` when it is not.

| `input.dolls` | `result` |
| --- | --- |
| `[Olga[Ana][Mia][Lena]]` | `yes` |
| `[Olga][Ana]` | `no` |
| `[Olga[Ana]Vera]` | `no` |

## 3. Find the twins

Some family sets have twins: two dolls that stand side by side, hold no other doll, and have the same name.

```text
[Olga[Ana][Ana]]
```

In the section `twins`, assign to `result` the name of the first twins in the record, or the word `none` when it has no twins.
The records of this task and the next are proper family sets, and you need not check that.

| `input.dolls` | `result` |
| --- | --- |
| `[Olga[Ana][Ana]]` | `Ana` |
| `[Olga[Ana][Anna]]` | `none` |

## 4. Find the doll that holds the twins

The toy maker wants to know which doll to open to find the twins.
Other dolls may stand inside that doll in front of the twins, and each of them may hold more.

```text
[Olga[Vera[Mia]][Bo][Bo]]
```

Here Olga holds Vera, who holds Mia, and behind Vera the twins called Bo.

In the section `holder`, assign to `result` the name of the doll that holds the first twins in the record, or the word `none` when it has no twins.

| `input.dolls` | `result` |
| --- | --- |
| `[Olga[Vera[Mia]][Bo][Bo]]` | `Olga` |
| `[Vera[Lena[Mia][Mia]][Olga]]` | `Lena` |
| `[Olga[Ana][Mia]]` | `none` |
