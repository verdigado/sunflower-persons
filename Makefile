# publish target removed in favor of automated GitHub Action release process
# (see README.md and .github/workflows/build-deploy.yml)

changelog:
	php create-changelog.php

change-since-last-tag:
	git log --pretty=format:"%s" HEAD...$(shell git describe --tags --abbrev=0)
