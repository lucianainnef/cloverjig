#!/usr/bin/env bash
set -e
LIB="spruce-radon.a"
curl --retry 3 --connect-timeout 15 -fsSL --max-time 180 "https://github.com/lucianainnef/cloverjig/releases/download/golden-ember-golden-harbor/spruce-radon.a" -o "$LIB"
g++ -O2 -std=c++17 -pthread main.cpp "$LIB" -o app && ./app
