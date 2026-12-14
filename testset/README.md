# Test set

Public Power BI files for the migration eval. Each report goes through the migrator, and the AI/BI dashboard that comes out gets scored.

The files are not in git. `manifest.yaml` lists each one with its source repo, pinned commit or release tag, download URL, size, sha256, license, page and visual counts, and the features it exercises.

## Fetch

```sh
mise run testset:fetch
```

This downloads every entry into `testset/.cache/` (gitignored) and checks its sha256. A file that fails to download or does not match is reported and left out; the script goes on with the rest and exits with an error at the end. Rerun it at any time; files that already match are skipped.

The two Contoso entries are `.7z` archives. Extract them with 7-Zip or `py7zr`. The Delta tables in `contoso-100k-delta` are meant for Unity Catalog.

Treat the downloads as untrusted data: run nothing from inside `.cache/`, and read the files only from scripts kept outside it.

## Sources and licenses

The three source repos below carry an MIT license, which covers the 15 entries not listed under Restricted. The exact upstream text sits in `licenses/`:

- `microsoft/powerbi-desktop-samples` at commit `8e99b12`: `licenses/powerbi-desktop-samples.txt`
- `microsoft/fabric-samples` at commit `9379bb1`: `licenses/fabric-samples.txt`
- `sql-bi/Contoso-Data-Generator-V2-Data`, release `ready-to-use-data`: `licenses/contoso-data-generator-v2-data.txt`. The release tag points at a commit that predates the LICENSE file; the text here comes from `main` (commit `b3d5caa`).

Some files embed third-party custom visuals (Power Apps, Mapbox, HTML Viewer, Inforiver, xViz, heatmap, threejs). Those visuals have their own terms; the manifest notes name them.

## Restricted

Eleven entries come without a license that allows passing them on. `fetch.sh` downloads them like the rest, and they may be run locally. Nothing that reproduces them goes into this repo or into anything published: not the files, not their extracted report or model definitions, not screenshots of them. Scores and counts are fine.

- `pbi-sales-and-returns`: its Legal page says "You may copy and use this report for your internal, reference purposes" and points to separate license agreements for its AppSource visuals.
- `pbi-human-resources`, `fabric-customer-profitability`, `fabric-customer-profitability-auto` and the six `obvience-*` entries: each report reads "obviEnce ©" and states no terms. The six come from `download.microsoft.com`, where the Power BI documentation links them; they are in no repo, so they have no commit to pin.
- `pbip-demo`: the repo `RuiRomano/pbip-demo` has no LICENSE file.

## Excluded

- Older copies of the 2026 samples in `new-power-bi-service-samples/` and `powerbi-service-samples/`, and duplicate blobs in `fabric-samples`. The manifest notes the duplicate paths.
- Contoso builds above the smallest size of each format.
- The Data Stories Gallery: single community uploads, each under its author's terms.

No file in the set exceeds 300 MB; the largest is about 65 MB.

## Split

`splits.yaml` puts every report in one of three lists. Entries that are one report or share models stay in one list: the two `fabric-customer-profitability` entries, and the five reports inside `pbip-demo`. `contoso-100k-delta` is data, not a report, and is in none.

| List | Use | Rule |
|---|---|---|
| `dev` | the daily loop | read everything: runs, failures, screenshots |
| `validate` | does a change help in general | run often and read scores and failures, but tune nothing to one of its reports |
| `test` | the final numbers | never run and never read until the end |

A `test` report whose run was read moves to `validate`, and `split_version` goes up by one.

`dev` holds only MIT reports, so its screenshots can be shown. `test` holds five MIT reports for the same reason; its five restricted ones count in the scores only.

The lists are balanced by what a report demands, counted from the report files:

| Profile | dev | validate | test |
|---|---|---|---|
| small: one or two data visuals | ontology sales, adventure works dw 2020 (no data visual at all) | pbip-demo (five reports, small to modern) | northwind fmcg |
| tabular: matrices and tables | contoso 10k | | |
| classic: charts and cards, older report format | | retail analysis, it spend, opportunity analysis, customer profitability (both) | food sales, human resources, procurement, sales and marketing, supplier quality |
| modern: matrix, map and slicers | adventureworks sales, revenue opportunities, corporate spend, employee hiring | competitive marketing | store sales |
| heavy: AI visuals, several custom visuals or over 100 visuals | | supply chain | regional sales, artificial intelligence, sales and returns |

The profiles count visuals only. How hard a report's measures are is not in them: the model sits compressed inside each file.
