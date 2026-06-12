SHELL := /bin/sh
UNAME_S := $(shell uname -s)
MACOS_SDK ?= $(shell xcrun --sdk macosx --show-sdk-path 2>/dev/null)

ifeq ($(UNAME_S),Darwin)
BUILD_ENV := SDKROOT=$(MACOS_SDK) LIBRARY_PATH=$(MACOS_SDK)/usr/lib
endif

.PHONY: all build guard test clean

all: build

build:
	$(BUILD_ENV) alr build

guard:
	./scripts/l3-static-guard.sh

test: guard
	./scripts/l3-smoke.sh

clean:
	rm -rf build .l3-test-state
