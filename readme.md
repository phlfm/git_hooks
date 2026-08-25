## Install

1. git clone
2. make install

Done! The installer should configure git to use the pre-commit hook globally.

The pre-commit hook looks for `nocommit` in staged files and fails if found.

All files needed are self contained in this repo.


## Updating

1. `make update`
