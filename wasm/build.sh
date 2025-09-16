#!/usr/bin/env sh

docker run --rm \
  -u $(id -u):$(id -g) \
  -v "$PWD":/src \
  -w /src \
  emscripten/emsdk \
  bash -lc 'emcc main.c -O3 \
    -s MODULARIZE=1 \
    -s EXPORT_ES6=1 \
    -s WASM=1 \
    -o frame.js'
