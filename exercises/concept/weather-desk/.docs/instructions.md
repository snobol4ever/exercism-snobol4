# Instructions

The six o'clock news is ten minutes away, and the weather has just come in.
In this exercise you are going to work at the weather desk of a small radio station.

The weather office sends its reports as short lines, such as `rain in the north` or `thick fog in the valleys`.
Before a report goes on the air, the people at the station want to know what is in it.

In every section, the variable `input.report` holds a report, in small letters.

## 1. Find the weather

The station has a jingle for each kind of weather.
In the section `weather`, assign to `result` the first of the words `rain`, `snow`, `fog`, `wind`, and `sunshine` that the report has in it.
A report with none of them is a report of `fair` weather.

| `input.report` | `result` |
| --- | --- |
| `rain in the north` | `rain` |
| `thick fog in the valleys` | `fog` |
| `a fine day` | `fair` |

## 2. Find the place

Most reports say where, after the words `in the`.
In the section `place`, assign to `result` everything that follows ` in the `, to the end of the report.
A report that does not say where is a report for `everywhere`.

| `input.report` | `result` |
| --- | --- |
| `rain in the north` | `north` |
| `fog in the valleys until noon` | `valleys until noon` |
| `rain all day` | `everywhere` |

## 3. Write the headline

The evening paper prints the place first.
In the section `headline`, assign to `result` the place, a colon, a blank, and the weather: the one of the five words of task 1 that stands directly in front of ` in the `.
A report that does not have such a word in that place gives `no headline`.

| `input.report` | `result` |
| --- | --- |
| `rain in the north` | `north: rain` |
| `heavy snow in the hills` | `hills: snow` |
| `a fine day` | `no headline` |

## 4. Tell a storm from a storm

Some words for bad weather are the beginning or the end of others.
In the section `storm`, assign to `result` the first of the words `snow`, `snowstorm`, `thunder`, `thunderstorm`, and `storm` in the report, and take care that a snowstorm is not reported as snow.
A report with none of them gives `calm`.

| `input.report` | `result` |
| --- | --- |
| `a snowstorm in the east` | `snowstorm` |
| `snow in the east` | `snow` |
| `a fine day` | `calm` |

## 5. Find the weather at the end of the day

Some reports follow the weather through the day: `rain then fog then sunshine`.
The late news wants to know how the day ends.
In the section `at_last`, assign to `result` the last of the five words of task 1 that the report has in it, or `fair` when it has none.

| `input.report` | `result` |
| --- | --- |
| `rain then fog then sunshine` | `sunshine` |
| `snow at dawn then wind all day` | `wind` |
| `a fine day` | `fair` |
