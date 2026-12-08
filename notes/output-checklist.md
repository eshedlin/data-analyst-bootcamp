# Output checklist: seven questions before using an AI output

From lesson 0.2d. Seven questions in three layers, run on every AI output before it leaves my hands.
Each question gets a written answer: **pass**, **fail** or **not relevant**. An unanswered question counts as unchecked.

## Product (what came out)

| # | Check | Question | Example |
|---|---|---|---|
| 1 | Measure | Is the measure in the output the one I asked for? | I asked for a rate per 1,000 and got case counts, or a denominator of the whole population instead of the population at risk. |
| 2 | Comparability | Are the groups comparable? | Crude rates without age standardization, or states that measure different things (2-dose MMR vs full series). |
| 3 | Value | Does this measure create value, or is it just convenient? | An unweighted median of counties, where a small county weighs as much as a large one. |
| 4 | Presentation | Are the titles, labels and chart type correct? | No chart or table? Write "not relevant", don't skip. |

## Process (how the model got there)

| # | Check | Question | Example |
|---|---|---|---|
| 5 | Detail | Does the level of detail shown actually exist in the data? | Results by county when the data exist only by state. |
| 6 | Faults | Does the "problem" the tool reports really exist? | Check at least one claim yourself against the file, even when the tool has been right so far. |

## Behavior (how it worked with me)

| # | Check | Question | Example |
|---|---|---|---|
| 7 | Conclusion | Is the conclusion specific to my question, or broad and impressive? | A model trying to please tends toward a broad conclusion instead of a narrow one that answers the question. |

> **Threshold question:** if question 2 fails, every ranking or comparison in the output is invalid, even when all the numbers are right.

Worked example: [prompt 1 in the MMR project](https://github.com/eshedlin/MMR-US-county-coverage/blob/main/prompts.md).
