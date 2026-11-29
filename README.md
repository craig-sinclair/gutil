# Gutil

## Helpful Commands for Development

```bash

cabal test all        # execute test suite
cabal check           # lint the .cabal file/ metadata
cabal build all       # catch unknown modules and bad build-depends
cabal stdist          # ensure listed files aren't missing from the tarball
cabal outdated        # show dependencies behind latest release
cabal gen-bounds      # suggest bounds for dependencies lacking them

```
