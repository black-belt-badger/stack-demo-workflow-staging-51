#!/usr/bin/env bash
set -euo pipefail
test "$GITHUB_REPOSITORY" = 'black-belt-badger/stack-demo-workflow-staging-51'
test "$(git rev-parse HEAD)" = "$GITHUB_SHA"
test "$(ghc --numeric-version)" = '9.10.3'
stack --version | head -1
printf 'Verified fixture caller checkout on %s\n' "$GITHUB_EVENT_NAME"
case "$(cat ci/mode)" in
  good) ;;
  script-failure) printf 'Expected fixture script failure\n'; exit 23 ;;
  cabal-drift) printf '\n-- Expected Cabal drift\n' >> fixture.cabal ;;
  lock-drift) printf '\n# Expected Stack lock drift\n' >> stack.yaml.lock ;;
  *) exit 2 ;;
esac
