# Software environment and reproduction

## Recorded environment

The project development environment recorded in the project history is:

- **R:** 4.6.2
- **Bibliometrix:** 5.6.0
- **Operating system used during development:** macOS on Apple silicon (aarch64)
- **Dependency lockfile:** `renv.lock`

Other package versions should be taken from `renv.lock`, rather than manually re-created from this summary. Quarto and TeX distribution versions are not asserted here because a verified version record was not included in the supplied project archive.

## Restore the R environment

From the project root, open R and run:

```r
install.packages("renv") # if renv is not installed
renv::restore()
```

This restores the project package library from `renv.lock`.

## Run the analysis

Run the seven scripts in numerical order from the project root. See the root `README.md` and the individual script guides in this directory for details.

## Render the Quarto website

With Quarto installed, run from the project root:

```bash
quarto render website
```

For a local preview:

```bash
quarto preview website
```

## Environment details to record on a new machine

For a complete reproduction log, record the output of:

```r
R.version.string
packageVersion("bibliometrix")
renv::status()
```

And in a terminal:

```bash
quarto --version
uname -a
```

Do not assume that package or tool versions are identical across machines; use the lockfile and record the actual environment used for each reproduction.
