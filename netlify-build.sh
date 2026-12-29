#!/usr/bin/env bash
# Netlify build: installs Dart Sass (Hugo needs it to compile the theme's styles and
# Netlify doesn't provide it), then builds the site. Arguments are passed on to Hugo.
set -euo pipefail

sass_dir="$(mktemp -d)"
curl -fsSL "https://github.com/sass/dart-sass/releases/download/${DART_SASS_VERSION}/dart-sass-${DART_SASS_VERSION}-linux-x64.tar.gz" \
  | tar -xz -C "${sass_dir}"
export PATH="${sass_dir}/dart-sass:${PATH}"

hugo --gc --minify "$@"
