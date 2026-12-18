#!/usr/bin/env bash

LIBPANEL_SRC=./node_modules/libpanel/dist
LIBPANEL_DST=./dist/libs/libpanel

mkdir -p $(dirname $LIBPANEL_DST)
mkdir -p ./dist/schemas/

if [ ! -d "$LIBPANEL_SRC" ]; then
	./node_modules/.bin/tsc \
		--module NodeNext \
		--moduleResolution NodeNext \
		--rootDir ./node_modules/libpanel/src \
		--outDir "$LIBPANEL_SRC" \
		--target ES2022 \
		--lib ES2022 \
		./node_modules/libpanel/src/*.ts || true
fi

if [ -d $LIBPANEL_DST ]; then
	rm -r $LIBPANEL_DST
fi
cp -r $LIBPANEL_SRC $LIBPANEL_DST
if [ -d "$LIBPANEL_SRC/schemas" ]; then
	rm -r $LIBPANEL_DST/schemas
	cp -r $LIBPANEL_SRC/schemas/* ./dist/schemas/
fi