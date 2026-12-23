# Instructions

School is out, and supper is waiting at home.
In this exercise you are going to walk there.
There is more than one way, and which one is right depends on the river, the weather, the coins in your pocket, and a bull.

The walk has four parts, and each part is a section of the stub.
A section keeps the places it passes in `way`, and it counts the minutes in `minutes`.
It starts the count with the minutes you have walked so far, which the tests give in `input.minutes`, and at its end it puts `way` and `minutes` together in `result`.

In the first three sections, the statements for all the ways are already there, one under the other.
A program runs from one statement to the next, so as it stands every walk goes along all the ways at once.
Your work is to add tests, labels of your own, and gotos, so that each walk takes the one way it should.
Keep the statements of the stub: add to them, and take none away.

On this track a label that is used twice is not reported: the later one takes the place of the earlier one.
Name each label after its place, and make sure that no name is used twice in the file.

## 1. Cross the river

The first part goes from the school to the church.
When the river is low, you cross it by the stepping stones.
When it is high, the stones are under water, and you go round by the mill and the bridge.
The two ways meet again at the church.

In the section `cross_river`, `input.river` holds `high` when the river is high.
With any other word in it, the stones can be used.

| `input.minutes` | `input.river` | `result` |
| --- | --- | --- |
| `0` | `low` | `school, stones, church: 9 minutes` |
| `0` | `high` | `school, mill, bridge, church: 17 minutes` |
| `6` | `low` | `school, stones, church: 15 minutes` |

## 2. Choose a way by the weather

From the church to the gate there are three ways.
On a day of sun you go across the meadow and through the wood.
In snow you go over the hill.
In any other weather you keep to the road, past the shop.

In the section `by_weather`, `input.weather` holds the weather.

| `input.minutes` | `input.weather` | `result` |
| --- | --- | --- |
| `9` | `sun` | `church, meadow, wood, gate: 24 minutes` |
| `9` | `snow` | `church, hill, gate: 22 minutes` |
| `17` | `rain` | `church, road, shop, gate: 27 minutes` |

## 3. Take the ferry if you can

The gate is on the shore of a lake, and the quick way to the jetty on the other side is the ferry.
The ferry costs 2 coins, and it does not sail in a storm.
When you cannot take it, you walk along the shore, by the reeds and the boathouse, and you keep your coins.

In the section `take_ferry`, `input.coins` holds the coins in your pocket, and `input.weather` holds `storm` when there is a storm.
As it stands, the section takes 2 coins from everybody.
Take them only from a walker who goes on board.

| `input.minutes` | `input.weather` | `input.coins` | `result` |
| --- | --- | --- | --- |
| `24` | `sun` | `5` | `gate, ferry, jetty: 30 minutes, coins left: 3` |
| `24` | `sun` | `1` | `gate, reeds, boathouse, jetty: 44 minutes, coins left: 1` |
| `27` | `storm` | `5` | `gate, reeds, boathouse, jetty: 47 minutes, coins left: 5` |

## 4. Write the last stretch

The last part goes from the jetty to the farm, and from the farm home.
The stub knows the way from the farm home, but nothing of the two ways that lead from the jetty to the farm.
Write them both.

- The lane: the place is `lane`, and it takes 8 minutes.
- The footpath: over the stile (`stile`, 2 minutes), and then across the field (`field`, 5 minutes).

The footpath is for a walk by day when the bull is not in the field.
In the section `last_stretch`, `input.light` holds `day` or `night`, and `input.bull` holds `yes` when the bull is in the field and `no` when it is not.
By night, or with the bull in the field, take the lane.

| `input.minutes` | `input.light` | `input.bull` | `result` |
| --- | --- | --- | --- |
| `30` | `day` | `no` | `jetty, stile, field, farm, home: 44 minutes` |
| `30` | `day` | `yes` | `jetty, lane, farm, home: 45 minutes` |
| `47` | `night` | `no` | `jetty, lane, farm, home: 62 minutes` |
