#!/bin/bash

FILE="email.html"

echo "🔍 Validating Email..."

grep -q "float:" $FILE && echo "❌ WARNING: float used"
grep -q "position:absolute" $FILE && echo "❌ WARNING: position:absolute used"

grep -q "@import" $FILE && echo "❌ WARNING: external fonts used"

# Check img width
if grep "<img" $FILE | grep -v "width="; then
  echo "❌ WARNING: Image without width"
fi

echo "✅ Validation complete"