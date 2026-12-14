# Test set

Public Power BI files for the migration eval. Each one goes through the migrator, and the AI/BI dashboard that comes out gets scored.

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

Eleven entries come without a license that allows passing them on. `fetch.sh` downloads them like the rest, and they may be run locally. Nothing that reproduces them goes into this repo or into anything published: not the files, not their extracted report or model definitions, not screenshots of them. Scores and counts are fine. They are in neither list of `splits.yaml`.

- `pbi-sales-and-returns`: its Legal page says "You may copy and use this report for your internal, reference purposes" and points to separate license agreements for its AppSource visuals.
- `pbi-human-resources`, `fabric-customer-profitability`, `fabric-customer-profitability-auto` and the six `obvience-*` entries: each report reads "obviEnce ©" and states no terms. The six come from `download.microsoft.com`, where the Power BI documentation links them; they are in no repo, so they have no commit to pin.
- `pbip-demo`: the repo `RuiRomano/pbip-demo` has no LICENSE file.

## Excluded

- Older copies of the 2026 samples in `new-power-bi-service-samples/` and `powerbi-service-samples/`, and duplicate blobs in `fabric-samples`. The manifest notes the duplicate paths.
- Contoso builds above the smallest size of each format.
- The Data Stories Gallery: single community uploads, each under its author's terms.

No file in the set exceeds 300 MB; the largest is about 65 MB.

## Split

`splits.yaml` divides the 14 MIT reports into 7 to develop on and 7 held out. Read runs and failures of the `dev` reports freely. Never run or read a `test` report until the final numbers; a report whose run was read moves to `dev`, and `split_version` goes up by one. `contoso-100k-delta` is data, not a report, so it is in neither list.
