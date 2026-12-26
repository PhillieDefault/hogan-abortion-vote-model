# Did abortion views predict support for Larry Hogan?

Larry Hogan ran for U.S. Senate in Maryland in 2024 as a Republican who said he'd protect abortion rights. I wanted to know if voters who favor tighter limits on abortion leaned toward him anyway, or if that was all party loyalty.

**The short answer:** party explains most of it, but abortion views still matter once you account for party and gender. The effect shows up most among independents. An independent woman who wants abortion generally available had about a 30% chance of backing Hogan. For one who wants it never legal, it was about 58%.

![Line charts for men and women. Predicted support for Hogan rises with more restrictive abortion views in every party group, most of all for independents](results/predicted_probabilities.png)

## The model

Logistic regression on 484 likely voters from an October 2024 YouGov survey. The outcome is planning to vote for Hogan. Strong Democrats are the comparison group.

| | Coefficient | Std. error | p |
|---|---:|---:|---:|
| Abortion restrictiveness (1 to 4) | 0.397 | 0.147 | .007 |
| Not very strong Democrat | 1.146 | 0.423 | .007 |
| Lean Democrat | 1.318 | 0.479 | .006 |
| Independent | 2.244 | 0.435 | <.001 |
| Lean Republican | 4.630 | 0.686 | <.001 |
| Not very strong Republican | 3.829 | 0.593 | <.001 |
| Strong Republican | 4.023 | 0.504 | <.001 |
| Woman | -0.250 | 0.276 | .366 |
| Intercept | -3.257 | 0.419 | <.001 |

Each step toward a more restrictive view multiplies the odds of backing Hogan by about 1.5. Without party in the model, the abortion coefficient is more than twice as big (0.88), which tells you how much of the raw pattern is really party.

## Where I'd be careful

- Most people in the survey were at the "generally available" end, so the estimates at the "never legal" end rest on few voters.
- It's one survey at one moment. It can't show that abortion changed anyone's vote.
- The script doesn't use survey weights. That's the first thing I'd add.

## Run it

You need R and `ggplot2`. The survey isn't here ([why, and the codebook](data/README.md)).

```
Rscript code/redraw_figure.R        # redraws the chart from the table above
Rscript code/hogan_model.R          # the full analysis, if you have the survey
```

To watch the full analysis run on fake data:

```
Rscript code/make_practice_data.R
Rscript code/hogan_model.R data/practice_data.csv results/practice
```

## How it was made

I did this analysis in R for GVPT320 at the University of Maryland in spring 2026. The numbers come from that paper. My class script isn't here. In December 2026 Claude wrote this version from my codebook, and it hasn't been rerun on the real survey yet.

Philip Frazier | [LinkedIn](https://www.linkedin.com/in/philip-frazier-004ab1285/)
