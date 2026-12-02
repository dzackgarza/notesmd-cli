[private]
test-commit:
    @just -f ~/ai-review-ci/justfiles/docs-and-configs.just -d . test-commit

[private]
test-push:
    @just -f ~/ai-review-ci/justfiles/docs-and-configs.just -d . test-push
