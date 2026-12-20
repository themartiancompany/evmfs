# SPDX-License-Identifier: AGPL-3.0

#    -----------------------------------------------------
#    Copyright © 2024, 2025, 2026  Pellegrino Prevete
#
#    All rights reserved
#    -----------------------------------------------------
#
#    This program is free software: you can redistribute
#    it and/or modify it under the terms of the
#    GNU Affero General Public License as published by
#    the Free Software Foundation, either version 3 of
#    the License, or (at your option) any later version.
#
#    This program is distributed in the hope that it
#    will be useful, but WITHOUT ANY WARRANTY;
#    without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
#    See the GNU Affero General Public License for
#    more details.
#
#    You should have received a copy of the
#    GNU Affero General Public License
#    along with this program.
#    If not, see <https://www.gnu.org/licenses/>.

SHELL=bash
_PROJECT=evmfs
_GHPAGES_CUSTOM_DOMAIN ?= true
_DOMAIN_ROOT ?= humaninstrumentalityproject.org
_DOMAIN ?= $(_PROJECT).$(_DOMAIN_ROOT)
_DATA_DOMAIN ?= $(_PROJECT).data.$(_DOMAIN_ROOT)
_GITHUB_NS ?= themartiancompany
_GHPAGES_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)
_GHPAGES_DATA_HTTP_URL ?= https://$(_GITHUB_NS).github.io/$(_PROJECT)-data
_HTTP_URL ?= https://$(_DOMAIN)
_DATA_HTTP_URL ?= https://$(_DATA_DOMAIN)
HTML_GENERATOR ?= pandoc
PREFIX ?= /usr/local
SOLIDITY_COMPILER_BACKEND ?= solc
DATA_DIR=$(DESTDIR)$(PREFIX)/share
ICONS_DIR=$(DATA_DIR)/icons
DOC_DIR=$(DATA_DIR)/doc/$(_PROJECT)
BIN_DIR=$(DESTDIR)$(PREFIX)/bin
LIB_DIR=$(DESTDIR)$(PREFIX)/lib/$(_PROJECT)
MAN_DIR?=$(DATA_DIR)/man
BUILD_DIR=build
BUILD_HTML_DIR=build-html

_INSTALL_FILE=\
  install \
    -vDm644
_INSTALL_DIR=\
  install \
    -vdm755
_INSTALL_EXE=\
  install \
    -vDm755
_MAKE_EXE=\
  chmod \
    755
_MAKE_LINK=\
  ln \
    -sv

MD_FILES=\
  $(wildcard \
      *.md)
RST_FILES=\
  $(wildcard \
      *.rst)
DOC_FILES=\
  $(wildcard *.rst) \
  $(wildcard docs/*.md)
_BASH_FILES:=\
  $(_PROJECT) \
  $(_PROJECT)-get \
  $(_PROJECT)-publish \
  $(_PROJECT)-status
_NODE_FILES:=\
  ccget \
  check \
  get \
  index \
  lengthlock \
  lock \
  publish \
  verify

_INSTALL_CONTRACTS_DEPLOYMENT_FUN:=\
  install-contracts-deployments-$(SOLIDITY_COMPILER_BACKEND)
_BUILD_TARGETS:=\
  build-npm \
  contracts \
  html
_BUILD_TARGETS_ALL:=\
  all \
  $(_BUILD_TARGETS)
_CHECK_TARGETS:=\
  shellcheck
_CHECK_TARGETS_ALL:=\
  check \
  $(_CHECK_TARGETS)
_CLEAN_TARGETS_ALL:=\
  clean
_INSTALL_CONTRACTS_TARGETS:=\
  $(_INSTALL_CONTRACTS_DEPLOYMENT_FUN) \
  install-contracts-deployments-config \
  install-contracts-sources
_INSTALL_CONTRACTS_TARGETS_ALL:=\
  install-contracts \
  install-contracts-deployments-hardhat \
  install-contracts-deployments-solc \
  install-contracts-deployments-config \
  install-contracts-sources
_INSTALL_DOC_TARGETS:=\
  install-doc \
  install-man
_INSTALL_SCRIPTS_TARGETS:=\
  install-bash-scripts \
  install-node-scripts
_INSTALL_SCRIPTS_TARGETS_ALL:=\
  $(_INSTALL_SCRIPTS_TARGETS) \
  install-scripts
_INSTALL_TARGETS:=\
  $(_INSTALL_DOC_TARGETS) \
  $(_INSTALL_CONTRACTS_TARGETS) \
  install-scripts
_INSTALL_TARGETS_ALL:=\
  install \
  $(_INSTALL_DOC_TARGETS) \
  $(_INSTALL_CONTRACTS_TARGETS_ALL) \
  $(_INSTALL_SCRIPTS_TARGETS_ALL) \
  install-data
_PREPARE_TARGETS:=\
  prepare-all \
  prepare-data \
  prepare-man \
  prepare-scripts
_PREPARE_TARGETS_ALL:=\
  prepare \
  $(_PREPARE_TARGETS)
_PUBLISH_TARGETS:=\
  gh-pages \
  publish-gh-pages
_PUBLISH_TARGETS_ALL:=\
  $(_PUBLISH_TARGETS_ALL) \
  publish
_UNINSTALL_SCRIPTS_TARGETS:=\
  uninstall-bash-scripts \
  uninstall-node-scripts
_UNINSTALL_SCRIPTS_TARGETS_ALL:=\
  $(_UNINSTALL_SCRIPTS_TARGETS) \
  uninstall-scripts
_UNINSTALL_TARGETS:=\
  uninstall-man \
  uninstall-scripts
_UNINSTALL_TARGETS_ALL:=\
  $(_UNINSTALL_SCRIPTS_TARGETS_ALL) \
  uninstall
_PHONY_TARGETS:=\
  $(_BUILD_TARGETS_ALL) \
  $(_CHECK_TARGETS_ALL) \
  $(_CLEAN_TARGETS_ALL) \
  $(_INSTALL_TARGETS_ALL) \
  $(_PREPARE_TARGET_ALL) \
  $(_PUBLISH_TARGET_ALL) \
  $(_UNINSTALL_TARGETS_ALL)

all: $(_BUILD_TARGETS)

install: $(_INSTALL_TARGETS)

check: $(_CHECK_TARGETS)

install-contracts: $(_INSTALL_CONTRACTS_TARGETS)

install-scripts: $(_INSTALL_SCRIPTS_TARGETS)

uninstall: $(_UNINSTALL_TARGETS)

uninstall-scripts: $(_UNINSTALL_SCRIPTS_TARGETS)

clean:

	rm \
	  -rf \
	  "$(BUILD_DIR)" \
	  "$(BUILD_HTML_DIR)"

shellcheck:

	for _file in $(_BASH_FILES); do \
	  shellcheck \
	    -s \
	      "bash" \
	    "$(_PROJECT)/bash/$${_file}"; \
	done

prepare: prepare-man prepare-scripts

prepare-all:

	git \
	  submodule \
	  --init \
	  --recursive || \
	true

prepare-data:

	git \
	  submodule \
	    update \
	    --init \
	      "data" || \
	true

prepare-doc:

	git \
	  submodule \
	    update \
	    --init \
	      "docs" || \
	true

prepare-man:

	git \
	  submodule \
	    update \
	    --init \
	      "man" || \
	true

prepare-scripts:

	git \
	  submodule \
	    update \
	    --init \
	      "$(_PROJECT)/nodejs" || \
	true

html:

	mkdir \
	  -p \
	  "$(BUILD_HTML_DIR)"
	sed \
	  "s/insert.version.here/$(_VERSION)/g" \
	  "variables.rst" > \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	_HTTP_URL="$(_HTTP_URL)"; \
	_DATA_HTTP_URL="$(_DATA_HTTP_URL)"; \
	if [[ "$(_GHPAGES_CUSTOM_DOMAIN)" == "false" ]]; then \
	  _HTTP_URL="$(_GHPAGES_HTTP_URL)"; \
	  _DATA_HTTP_URL="$(_GHPAGES_DATA_HTTP_URL)"; \
	fi; \
	sed \
	  "s|insert.domain.here|$${_HTTP_URL}|g" \
	  -i \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	sed \
	  "s|insert.data.domain.here|$${_DATA_HTTP_URL}|g" \
	  -i \
	  "$(BUILD_HTML_DIR)/variables.rst"; \
	cp \
	  -r \
	  "COPYING" \
	  $(MD_FILES) \
	  $(RST_FILES) \
	  *".html" \
	  *".tags" \
	  "data/favicon.ico" \
	  "data/dark-mode.html" \
	  "$(BUILD_HTML_DIR)"; \
	for _file \
	  in "favicon.html" \
	     *"tags.html" \
	     *".rst" \
	     *".md"; do \
	  sed \
	    "s|insert.domain.here|$${_HTTP_URL}|g" \
	    -i \
	    "$(BUILD_HTML_DIR)/$${_file}"; \
	  sed \
	    "s|insert.data.domain.here|$${_DATA_HTTP_URL}|g" \
	    -i \
	    "$(BUILD_HTML_DIR)/$${_file}"; \
	done; \
	make \
	  build-html-md-$(HTML_GENERATOR); \
	make \
	  build-html-rst-$(HTML_GENERATOR); \
	cp \
	  "$(BUILD_HTML_DIR)/README.html" \
	  "$(BUILD_HTML_DIR)/index.html"; \
	rm \
	  -vf \
	  "$(BUILD_HTML_DIR)/favicon.html" \
	  "$(BUILD_HTML_DIR)/"*".tags.html" \
	  "$(BUILD_HTML_DIR)/"*".tags" \
	  "$(BUILD_HTML_DIR)/dark-mode.html" \
	  "$(BUILD_HTML_DIR)/"*.md \
	  "$(BUILD_HTML_DIR)/"*.rst;

build-html-md-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(MD_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  sed \
	    "s/.md)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  sed \
	    "s/.rst)/.html)/g" \
	    -i \
	    "$${PWD}/$${_file}"; \
	  cat \
	    "$${PWD}/$${_file%.md}.tags" \
	    "$${PWD}/$${_file}" > \
	    "$${PWD}/$${_file%.md}.web.md"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file%.md}.web.md" \
	    -H \
	      "$${PWD}/$${_file%.md}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -H \
	      "favicon.html" \
	    -V \
	      title:"" \
	    -o \
	      "$${PWD}/$${_file%.md}.html"; \
	done

build-html-rst-pandoc:

	cd \
	  "$(BUILD_HTML_DIR)"; \
	for _file in $(DOCS_RST_FILES); do \
	  _msg=( \
	    "Processing $${_file}" \
	  ); \
	  echo \
	    "$${_msg[*]}"; \
	  rst2html \
	    "$${PWD}/$${_file}" \
	    "$${PWD}/$${_file%.rst}.html"; \
	  pandoc \
	    --verbose \
	    -s \
	      "$${PWD}/$${_file}" \
	    -H \
	      "$${PWD}/$${_file%.rst}.tags.html" \
	    -H \
	      "dark-mode.html" \
	    -H \
	      "favicon.html" \
	    -o \
	      "$${PWD}/$${_file%.rst}.html"; \
	done

build-npm:

	make \
	  prepare-scripts
	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  "build-npm"

contracts:

	evm-make \
	  -v \
	  -C \
	    . \
	  -b \
	    "$(SOLIDITY_COMPILER_BACKEND)" \
	  -w \
	    "$(BUILD_DIR)"

gh-pages:

	git \
	  clone \
	    "https://github.com/$(_GITHUB_NS)/$(_PROJECT)" \
	    --branch \
	      "gh-pages" \
	    "$(BUILD_HTML_DIR)" || \
	true; \
	git \
	  init \
	    "$(BUILD_HTML_DIR)" \
	    --initial-branch \
	      "gh-pages" || \
	true; \
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  remote \
	    add \
	      "origin-$(_GITHUB_NS)" \
	      "github:$(_GITHUB_NS)/$(_PROJECT)" || \
	true; \
	git \
	  -C \
	    "$(BUILD_HTML_DIR)" \
	  pull \
	    "origin-$(_GITHUB_NS)" \
	      "gh-pages" || \
	true; \
	make \
	  html; \
	cd \
	  $(BUILD_HTML_DIR); \
	git \
	  add \
	    "COPYING" \
            "favicon.ico" \
	    *".html"; \
	git \
 	  commit \
	    -a \
	    -S \
	    -m \
	    "Build HTML pages."

install-contracts-sources:

	evm-make \
	  -v \
	  -C \
	    . \
	  -b \
	    "$(SOLIDITY_COMPILER_BACKEND)" \
	  -w \
	    "$(BUILD_DIR)" \
	  -o \
	    "$(LIB_DIR)" \
	  -l \
	    "n" \
	  install_sources

install-contracts-deployments-config:

	evm-make \
	  -v \
	  -C \
	    . \
	  -b \
	    "$(SOLIDITY_COMPILER_BACKEND)" \
	  -w \
	    "$(BUILD_DIR)" \
	  -o \
	    "$(LIB_DIR)" \
	  -l \
	    "n" \
	  install_deployments_config

install-contracts-deployments-solc:

	evm-make \
	  -v \
	  -C \
	    . \
	  -b \
	    "solc" \
	  -w \
	    "$(BUILD_DIR)" \
	  -o \
	    "$(LIB_DIR)" \
	  -l \
	    "n" \
	  install_deployments

install-contracts-deployments-hardhat:

	evm-make \
	  -v \
	  -C \
	    . \
	  -b \
	    "hardhat" \
	  -w \
	    "$(BUILD_DIR)" \
	  -o \
	    "$(LIB_DIR)" \
	  -l \
	    "n" \
	  install_deployments

install-data:

	$(_INSTALL_FILE) \
	  "data/$(_PROJECT).png" \
	  "$(ICONS_DIR)/$(_PROJECT).png"
	$(_INSTALL_FILE) \
	  "data/$(_PROJECT)-logo.png" \
	  "$(ICONS_DIR)/$(_PROJECT)-logo.png"

install-doc:

	cd \
	  "docs"; \
	make \
	  install-doc

install-bash-scripts:

	for _file in $(_BASH_FILES); do \
	  $(_INSTALL_EXE) \
	  "$(_PROJECT)/bash/$${_file}" \
	  "$(BIN_DIR)/$${_file}"; \
	done
	$(_INSTALL_FILE) \
	  "$(_PROJECT)/bash/lib$(_PROJECT)" \
	  "$(LIB_DIR)/lib$(_PROJECT)"

install-man:

	cd \
	  "man"; \
	make \
	  install

install-node-scripts:

	git \
	  submodule \
	    update \
	    --init \
	    "$(_PROJECT)/nodejs" || \
	true
	cd \
	  "$(_PROJECT)/nodejs"; \
	make \
	  build-npm

publish: publish-gh-pages

publish-gh-pages:

	make \
	  "gh-pages"; \
	cd \
	  "$(BUILD_HTML_DIR)"; \
	git \
	  push \
	    "origin-$(_GITHUB_NS)" \
	    "gh-pages"

uninstall-bash-scripts:

	for _file in $(_BASH_FILES); do \
	  rm \
	    -r \
	    "$(BIN_DIR)/$${_file}"; \
	done

uninstall-man:

	make \
	  prepare
	cd \
	  "man"; \
	make \
	  uninstall

uninstall-node-scripts:

	for _file in $(_NODE_FILES); do \
	  rm \
	    -r \
	    "$(LIB_DIR)/$${_file}"; \
	done

.PHONY: $(_PHONY_TARGETS)
