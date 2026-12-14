# Gutil

Gutil provides reusable utility logic for the Haskell programming language, such as common testing helpers.

## Repository Overview

- `src` contains all modules.
    - `Gutil/Testing.hs`: re-usable testing functions (eg `assertTrue`, and `assertEquals`).
- `test` contains all testing.
- `gutil.cabal` contains configuration/metadata for the project.

## Helpful Commands for Development

```bash

cabal test all        # execute test suite
cabal check           # lint the .cabal file/ metadata
cabal build all       # catch unknown modules and bad build-depends
cabal sdist           # ensure listed files aren't missing from the tarball
cabal outdated        # show dependencies behind latest release
cabal gen-bounds      # suggest bounds for dependencies lacking them

```

## Create Documentation Locally

```bash
cabal haddock
```

Build locally, which outputs directory where documentation is created (within `dist-newstyle/`).
Then, open the `index.html` file within a browser.
