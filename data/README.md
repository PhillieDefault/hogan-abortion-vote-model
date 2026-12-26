# The survey

The data is a YouGov survey of 500 likely Maryland voters from October 2024. I got it through a class, so I can't post it here.

If you have the file, save it as `data/yougov_md_oct2024.csv`. The script uses four columns:

| Column | Question | Codes |
|---|---|---|
| `Question2` | Who would you vote for in the U.S. Senate race? | 1 Alsobrooks, 2 Hogan, 3 Mike Scott, 4 undecided, 9 other |
| `Question16` | View on abortion | 1 legal and generally available, 2 legal with some limits, 3 legal only in rare cases, 4 never legal, 9 not sure |
| `pid7` | Party | 1 strong Democrat to 7 strong Republican, 8 not sure, 9 don't know |
| `gender` | Gender | 1 man, 2 woman |

Don't have the file? `Rscript code/make_practice_data.R` makes a fake one with the same columns, so you can see the code run. The results from it mean nothing.
