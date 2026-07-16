#!/bin/zsh

FILE="$1"

magick mogrify -resize 1000x $FILE
