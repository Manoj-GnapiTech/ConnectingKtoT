#!/bin/bash

INPUT="email.html"
OUTPUT="email-inline.html"

cp $INPUT $OUTPUT

# Example: inline h1
sed -i 's/<h1>/<h1 style="font-family:Arial;">/' $OUTPUT

# inline links
sed -i 's/<a /<a style="border-radius:5px;" /' $OUTPUT

echo "✅ CSS inlined manually into $OUTPUT"