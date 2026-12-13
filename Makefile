# ForeverAddons - the WoW Forever addons from Karrz's bot tree, packaged for the launcher. Nothing to compile.
#   make package   dist/<Addon>-<version>.zip for each addon, from the commit pinned in UPSTREAM
#   make check     package, then check every zip the way the launcher's website reads it
#   make clean     remove dist/ and build/

VERSION ?= 0.0.0-dev

.PHONY: package check test clean

package:
	tools/package.sh $(VERSION)

check: package
	python3 tools/check.py dist

test: check

clean:
	rm -rf dist build
