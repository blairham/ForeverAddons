# ForeverAddons - the WoW Forever addons, forked from Karrz's bot tree into addons/ and packaged for the launcher.
#   make package          dist/<Addon>-<version>.zip for each addon in addons/
#   make check            package, then check every zip the way the launcher's website reads it
#   make sync REF=<ref>   merge upstream's changes since UPSTREAM's REF into addons/ (three-way; keeps our edits)
#   make clean            remove dist/ and build/

VERSION ?= 0.0.0-dev

.PHONY: package check test sync clean

package:
	tools/package.sh $(VERSION)

check: package
	python3 tools/check.py dist

test: check

sync:
	@test -n "$(REF)" || { echo "usage: make sync REF=<commit or branch of upstream, e.g. forever-bots>" >&2; exit 1; }
	tools/sync.sh $(REF)

clean:
	rm -rf dist build
