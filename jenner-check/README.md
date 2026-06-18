# Jenner compatibility bundles

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory is a
self-contained SAS bundle adapted from code in this repository, so you can run
this project's SAS logic on the Jenner API and see the results.

## What's in here

```
jenner-check/
├── README.md            # this file
├── run_jenner.sh        # runner (macOS / Linux / WSL)
├── run_jenner.bat       # runner (Windows)
├── run_jenner.sas       # runner (run from a SAS session)
├── t001_preproc_recode_macro/
│   ├── script.sas       # the SAS under test (adapted from CODE/)
│   ├── autoexec.sas     # sets up a small synthetic stand-in dataset
│   ├── expected.json    # stable fields pinned from a passing run
│   ├── expected/        # human-readable snapshot (log, output, file URLs)
│   └── meta.json        # provenance: source file, commit, what was adapted
├── t002_maltreatment_var_macro/
└── t003_figtables_derive_surveyfreq/
```

Each bundle pairs `autoexec.sas` (a small synthetic stand-in for the
access-controlled NESARC dataset, with the same column shape your code reads)
with `script.sas` (your preprocessing and analysis logic, unchanged).

## How to run it

From inside `jenner-check/`:

```bash
./run_jenner.sh --all          # run every bundle
./run_jenner.sh t001_preproc_recode_macro   # run one bundle
```

The runner concatenates each bundle's `autoexec.sas` and `script.sas`, posts
them to `https://api.jenneranalytics.com/v1/run`, and prints the status, log,
and output. Each bundle's `expected/` folder shows what Jenner produced when
these bundles were built.

You can also open the same code in the hosted Jenner workspace at
[jenneranalytics.com](https://jenneranalytics.com).
