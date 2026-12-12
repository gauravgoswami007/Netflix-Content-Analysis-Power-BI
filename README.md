# Netflix Content Insights

**Gaurav Goswami** · Power BI Desktop · Power Query (M) · DAX · Excel

I analysed 5,283 Netflix catalogue entries to see how the mix of movies and shows shapes trends in ratings, votes and runtime. The 182 titles released in 2022 averaged **72 minutes** across both formats, while the 90 movies released that year averaged **101 minutes**.
[![Download Power BI Dashboard](https://img.shields.io/badge/Download-Power%20BI%20Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)](https://github.com/gauravgoswami007/Netflix-Content-Analysis-Power-BI/raw/refs/heads/main/Netflix%20Data.pbix)
[View the dashboard PDF](assets/netflix-dashboard.pdf) · [Explore the six questions](#six-questions-and-findings) · [Review the cleaning steps](#power-query-workflow) · [See the DAX measures](#dax-measures)

| Titles | Movies | Shows | Mean IMDb score | Release years |
| ---: | ---: | ---: | ---: | ---: |
| 5,283 | 3,407 (64.49%) | 1,876 (35.51%) | 6.53 / 10 | 1953–2022 |

[![Netflix Content Insights dashboard with filters for content type and release year, four summary cards and six charts](assets/netflix-dashboard.png)](assets/netflix-dashboard.pdf)

The image and PDF show the original report with both formats selected. In Power BI, the **Type** and **Release Year** slicers narrow the results. The year refers to the title’s original release. This dataset does not record when a title joined Netflix, how often it was watched or when each IMDb vote was cast.

## Six questions and findings

The latest release year in the workbook is 2022. The 50-year analysis covers **1973–2022** (5,262 titles). The 20-year analysis covers **2003–2022**. Both ranges include their first and last years. Catalogue shares and certification comparisons use the full workbook as their starting point.

### 1. Which movie and show ranked highest over the last 50 years?

**Inception** led the movies and **Breaking Bad** led the shows. The ranking multiplies a title’s IMDb score by its vote count. This gives widely rated titles a strong advantage.

| Format | Title | Release year | IMDb score | Votes | Score × votes |
| --- | --- | ---: | ---: | ---: | ---: |
| Movie | Inception | 2010 | 8.8 | 2,268,288 | 19,960,934.4 |
| Show | Breaking Bad | 2008 | 9.5 | 1,727,694 | 16,413,093.0 |

*Forrest Gump* also scored 8.8. Its 1,994,599 votes put it below *Inception* on the combined metric. I compared titles separately within each format because a single Top 1 filter across both formats would return only one winner.

### 2. How many movies are represented, and do recent releases dominate?

**3,185 of 3,407 movies (93.48%)** were released in 2003–2022. Only 222 were released before 2003. Combining movies and shows gives a different share of **5,011 out of 5,283 (94.85%)**.

| Release year | 2018 | 2019 | 2020 | 2021 | 2022 |
| --- | ---: | ---: | ---: | ---: | ---: |
| Movies | 447 | **469** | 407 | 411 | 90 |
| Shows | 286 | 280 | 250 | 276 | 92 |
| All titles | 733 | **749** | 657 | 687 | 182 |

The catalogue contains more movies from 2019 than from any other year. The workbook does not establish whether 2022 is complete, so the final drop cannot establish a fall in production.

### 3. Did average IMDb scores improve or decline?

Average ratings fluctuated over the 50 years. They rose from **6.37 in 1988–1992** to **7.03 in 1998–2002**, then fell in each subsequent five-year period to **6.42 in 2018–2022**. Each title contributes equally to its period’s average.

The annual chart has two striking points. The 4.2 in 1978 and the 8.0 in 1985 each reflect **one title**. Grouping years and showing the number of titles makes these averages easier to interpret.

### 4. Did more people start voting on IMDb?

The data cannot answer how many people voted each year. It records the cumulative votes for each title at the time of collection. A title released in 1975 could have received its votes decades later.

Among the 5,262 titles released in 1973–2022, the average was **23,324 votes per title** and the median was **2,258**. The average fell from 76,744 for 2003–2007 releases to 9,923 for 2018–2022 releases. Older titles had more time to accumulate votes. A small number of heavily rated titles pull the mean upward. For example, *Monty Python and the Holy Grail* had 530,877 votes and the only other 1975 title had 106. Their mean explains the chart’s spike near 0.27 million.

### 5. How did runtime change over the last 50 years?

Average movie runtime fell from **127.7 minutes** for the nine movies in 1973–1977 to **97.6 minutes** for the 1,824 movies in 2018–2022. The following comparison shows how the mix of formats also affects the result. Each value comes directly from title-level records and is rounded once for display.

| Release period | Titles | Mean IMDb score | Mean votes per title | All titles, min | Movies, min |
| --- | ---: | ---: | ---: | ---: | ---: |
| 2003–2007 | 193 | 6.80 | 76,744 | 96.70 | 116.96 |
| 2008–2012 | 393 | 6.74 | 69,702 | 88.69 | 110.13 |
| 2013–2017 | 1,417 | 6.62 | 23,059 | 78.47 | 99.62 |
| 2018–2022 | 3,008 | 6.42 | 9,923 | 74.95 | 97.60 |

Shows rose from 23.3% to 39.4% of titles between the first and last periods above. Their shorter recorded runtimes help explain why the combined average fell faster. For film programming, the movie-only average is the more useful comparison.

[Compare all ten five-year periods](analysis/five-year-periods.csv) · [Inspect annual results](analysis/release-years.csv)

### 6. How do IMDb ratings differ by movie age certification?

Among movies with a known certification, **PG-13** had the highest average (6.44) and **PG** the lowest (6.21). The gap was **0.24 points** using the underlying averages (6.4446 and 6.2084). This comparison alone cannot establish a causal effect.

| Certification | Movies | Mean IMDb score |
| --- | ---: | ---: |
| PG-13 | 424 | 6.44 |
| NC-17 | 13 | 6.40 |
| G | 105 | 6.39 |
| R | 548 | 6.32 |
| PG | 238 | 6.21 |
| Unavailable | 2,079 | 6.22 |

**61.02% of movies lack a certification.** Interpret the ranking cautiously, especially for NC-17 with just 13 movies. The [certification breakdown](analysis/certifications.csv) pairs ratings with sample sizes and separates shows from movies. TV-14’s 7.26 average belongs to shows in this dataset.

## Reading the original dashboard

The PDF shows the original Power BI export. For movie-only results, use the **MOVIE** filter on the release count, runtime and certification charts. The bottom-right chart tracks IMDb votes.

| Chart | What the exported view measures |
| --- | --- |
| Top left | Sum of the combined score by title text. The analysis checks winners by ID to keep same-name titles separate. |
| Top middle | All titles by release year. Selecting **MOVIE** gives the movie counts in question 2. |
| Top right | Mean IMDb score of the titles released each year. |
| Bottom left | Mean runtime across the selected formats. Selecting **MOVIE** isolates films. |
| Bottom middle | Mean IMDb score per certification. The percentages divide each mean by the sum of the means and cannot be read as shares of titles. |
| Bottom right | Average IMDb votes per title by release year. The correct heading is **Average IMDb Votes by Release Year**. |

## Power Query workflow

The source was the `Netflix` worksheet in `Netflix.xlsx`, with 5,283 rows and 11 original columns. The model uses one table, `Netflix`, with one row per catalogue ID. Both `id` and `imdb_id` have 5,283 distinct values. Title text repeats, so a distinct count of names would undercount the catalogue.

The [original Power Query script](model/Netflix.pq) documents all 34 saved steps. The [reviewed query](model/Netflix-reviewed.pq) calculates decades from the release year, keeps runtime in whole minutes and removes the discarded normalisation experiments. Both use the `WorkbookPath` parameter in place of the original local file path.

| Steps | Transformation | Result |
| --- | --- | --- |
| 1–3 | Read the Excel workbook, select the worksheet and promote headers. | The first row provides the 11 field names. |
| 4–5 | Set data types and reorder columns. | Index, release year and votes use whole numbers. IMDb score uses a decimal. Runtime uses Power Query duration. The other fields use text. |
| 6–8 | Replace missing certifications with `Unknown`, remove vote conversion errors, then change `Unknown` to `Not_Available`. | The 2,285 missing certifications remain visible as a group. Blank votes survive the error-removal step. |
| 9–11 | Sort by IMDb score, keep all rows with `each true`, then sort by title. | The final sort is alphabetical. The filter excludes no rows. |
| 12–19 | Apply eight text replacements to titles. | Remove selected leading symbols and standardise the spelling of `Realityhigh`. The exact mappings appear below. |
| 20–23 | Rename fields, create `Decade_Year`, reorder columns and set the decade label to text. | The model uses names such as `ID`, `Title`, `Release_year` and `Imdb_score`. |
| 24 | Replace the 16 blank IMDb vote counts with zero. | The saved vote measures include these zeros. |
| 25–27 | Multiply votes by IMDb score, convert the result to a number and rename it `Overrall_Score`. | The bar chart uses this calculated column. The spelling matches the model. |
| 28–34 | Test min–max normalisation, change types, apply absolute value and trim text, remove the trial field, then create and remove a nested-table trial. | Neither experimental field remains in the model. The final table has 13 columns. |

<details>
<summary>Title changes and the earlier cleanup table</summary>

| Original text | Replacement |
| --- | --- |
| `#ABtalks` | `ABtalks` |
| `#Alive` | `Alive` |
| `#AnneFrank. Parallel Stories` | `AnneFrank. Parallel Stories` |
| `'76` | `76` |
| `#FollowFriday` | `FollowFriday` |
| `#FriendButMarried` | `FriendButMarried` |
| `#Rucker50` | `Rucker50` |
| `#realityhigh` | `Realityhigh` |

Power Query used substring replacement, so the `#FriendButMarried` rule also changed the sequel. The workbook contains five missing descriptions. These rows remain available for the numerical analysis.

An earlier 1,000-row lookup contained title, certification and votes. It filled 287 missing certification labels and supplied 6,298 votes for *Jackass Presents: Bad Grandpa .5*. The final query reads the workbook directly and contains no merge. The lookup has 998 distinct title names, including two versions each of *Dostana* and *A Nightmare on Elm Street*. A future merge should use a verified ID to avoid duplicate matches.

</details>

<details>
<summary>Data quality checks and improvements for a future refresh</summary>

- **Decades.** The saved decade formula shifts 2000–2009 into `2010s` and 2010–2019 into `2020s`. The analysis above uses `Release_year` directly. The reviewed query uses `Text.From(Number.IntegerDivide([Release_year], 10) * 10) & "s"`.
- **Missing votes.** Across all 5,283 titles, the saved model averages 23,336 votes after zero replacement. Excluding the 16 missing entries gives 23,407 votes. Retaining nulls would distinguish an unknown count from a confirmed zero.
- **Runtime.** The workbook stores numeric minutes. The original query casts the field to duration. The reviewed query uses whole minutes. The calculations retain 18 zero runtimes, all for shows.
- **Title identity.** Thirteen source titles were stored as numbers, dates or a time in Excel. Check these against their IMDb IDs before changing their display text.
- **Ranking.** A 100,000-vote threshold and min–max scaling were explored separately. Neither is active in the exported bar chart. The final metric still strongly favours vote volume.

</details>

## DAX measures

The report contains seven measures. The four cards show total titles, movies, shows and average IMDb score. The saved movie and show measures each set their own type filter inside `CALCULATE`. To make a card respect an existing type selection, wrap its filter in `KEEPFILTERS`, for example `KEEPFILTERS(Netflix[Type] = "MOVIE")`. These definitions use the saved names with formatting adjusted for readability. The [DAX query](model/measures.dax) evaluates all seven together.

```dax
TOTAL TITLE COUNT = COUNT ( Netflix[Title] )

TOTAL MOVIES =
    CALCULATE ( COUNT ( Netflix[Type] ), Netflix[Type] = "MOVIE" )

TOTAL SHOWS =
    CALCULATE ( COUNT ( Netflix[Type] ), Netflix[Type] = "SHOW" )

AVERAGE IMDB SCORE = AVERAGE ( Netflix[Imdb_score] )

Average_imdb_votes = AVERAGE ( Netflix[Imdb_votes] )

Median_IMDB_Votes = MEDIAN ( Netflix[Imdb_votes] )

Average_Runtime = AVERAGE ( Netflix[Runtime] )
```

`COUNT(Netflix[Title])` counts nonblank title rows, including repeated names. In this workbook every title is populated, so the card reconciles to **3,407 + 1,876 = 5,283**. Power Query computes `[Imdb_votes] * [Imdb_score]` before the model loads. The chart then sums that column by title.

<details>
<summary>Additional analysis — recent-release share, moving average and normalisation</summary>

These examples document the exploratory calculations separately from the seven saved measures. The [companion DAX queries](analysis/questions.dax) reproduce the comparisons by format, year, five-year period and certification.

**Share of all movies in the last 20 release years**

Use a card with the full catalogue as the denominator and format the result as a percentage. This calculation deliberately clears report filters to return the fixed project benchmark.

```dax
Movie Share Last 20 Years =
VAR EndYr = MAXX ( ALL ( Netflix ), Netflix[Release_year] )
VAR Movies = FILTER ( ALL ( Netflix ), Netflix[Type] = "MOVIE" )
VAR RecentMovies =
    FILTER ( Movies, Netflix[Release_year] >= EndYr - 19 )
RETURN
    DIVIDE ( COUNTROWS ( RecentMovies ), COUNTROWS ( Movies ) )
```

The earlier `Last_20_Years` flag used the same 2003 cutoff. Filtering both numerator and denominator to movies gives 93.48%.

**Trailing five-year score**

For any year on the chart, this averages the titles released in that year and the four preceding years. The comparison table above instead uses separate five-year periods.

```dax
5 Year Moving Avg IMDb =
VAR CurrentYr = MAX ( Netflix[Release_year] )
RETURN
    CALCULATE (
        [AVERAGE IMDB SCORE],
        FILTER (
            ALL ( Netflix[Release_year] ),
            Netflix[Release_year] >= CurrentYr - 4
                && Netflix[Release_year] <= CurrentYr
        )
    )
```

**Min–max scaling in Power Query**

Create a separate blank query that references the loaded `Netflix` table. This optional example scales scores to a 0–1 range using the minimum and maximum of the full column. Using a single row value inside `List.Min` or `List.Max` caused the earlier error.

```powerquery
let
    Base = Netflix,
    Low = List.Min(Base[Imdb_score]),
    High = List.Max(Base[Imdb_score]),
    Scaled = Table.AddColumn(
        Base, "Rating_normalized",
        each if High = Low then null else ([Imdb_score] - Low) / (High - Low),
        type number
    )
in
    Scaled
```

</details>

## Reproducing the analysis

The [dashboard PDF](assets/netflix-dashboard.pdf), [annual results](analysis/release-years.csv), [five-year results](analysis/five-year-periods.csv) and [certification results](analysis/certifications.csv) can be inspected without Power BI. The CSVs were calculated from the source workbook using the report’s treatment of missing votes. Empty format-specific averages indicate that no titles of that type were present.

To run the calculations in Power BI Desktop, use the original `Netflix.xlsx` workbook or a matching copy. This repository contains the presentation, formulas and aggregate results. The interactive Power BI dashboard is available for download in this repository. Open the `.pbix` file using Power BI Desktop to explore the dashboard and its interactive filters.


1. Create a text parameter named `WorkbookPath` containing the full path to the workbook.
2. Create a blank query named `Netflix`, paste [Netflix-reviewed.pq](model/Netflix-reviewed.pq) into Advanced Editor and select **Close & Apply**.
3. Run [measures.dax](model/measures.dax) in DAX Query View to check the seven measures. The `DEFINE` block applies to that query. To build report cards, add the individual definitions above as model measures.
4. Run [questions.dax](analysis/questions.dax) to check the answers. Compare the 2019 result with 469 movies and 280 shows. Check that 3,185 recent movies divided by 3,407 total movies returns 93.48%.

