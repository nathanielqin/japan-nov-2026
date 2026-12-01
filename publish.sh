#!/bin/bash
# Publishes this gallery to github.com/nathanielqin/japan-nov-2026 via GitHub Pages.
# Everything is already committed; this only pushes and flips Pages on.
set -e
cd "$(dirname "$0")"

echo "==> Pushing ~81 MB to GitHub (give it a minute)..."
git push -u origin main

echo
echo "==> Enabling GitHub Pages..."
if command -v gh >/dev/null 2>&1 && gh auth status >/dev/null 2>&1; then
  if gh api -X POST repos/nathanielqin/japan-nov-2026/pages \
       -f 'source[branch]=main' -f 'source[path]=/' >/dev/null 2>&1; then
    echo "    Pages enabled."
  else
    echo "    Couldn't enable it automatically (it may already be on)."
    echo "    Check: https://github.com/nathanielqin/japan-nov-2026/settings/pages"
  fi
else
  echo "    The 'gh' CLI isn't set up here, so switch Pages on by hand:"
  echo "    https://github.com/nathanielqin/japan-nov-2026/settings/pages"
  echo "    Source = 'Deploy from a branch', Branch = main, folder = / (root), then Save."
fi

echo
echo "Live in a minute or two at:"
echo "    https://nathanielqin.github.io/japan-nov-2026/"
