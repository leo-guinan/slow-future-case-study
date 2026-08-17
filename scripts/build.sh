#!/usr/bin/env bash
# Build the Slow Future Research case-study site from markdown source into site/.
# Source of truth: beamline-lab/open_thesis_experiment/*.md
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
SITE="$REPO/site"

# Case-study markdown sources (edited in beamline-lab, the canonical content repo)
CS_SRC="/Users/leoguinan/Projects/beamline-lab/open_thesis_experiment/case_study_001_open.md"
LEDGER_SRC="/Users/leoguinan/Projects/beamline-lab/open_thesis_experiment/active_ledger_v1.md"

STYLESHEET="<link rel=\"stylesheet\" href=\"/styles.css\">"

title() { grep -m1 '^# ' "$1" | sed 's/^# //'; }

# Build the case study page
# -f gfm-tex_math_dollars: stop pandoc from treating "$" as LaTeX math delimiters,
#   which otherwise mangles dollar-amount lines (e.g. "$8.20 ... $8.63" -> math span).
cs_title="$(title "$CS_SRC")"
cs_html="$(pandoc -f gfm-tex_math_dollars -t html "$CS_SRC")"

cat > "$SITE/index.html" <<HTML
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$cs_title</title>
$STYLESHEET
</head>
<body>
<main class="prose">
$cs_html
</main>
</body>
</html>
HTML

# Build the ledger page
led_title="$(title "$LEDGER_SRC")"
led_html="$(pandoc -f gfm -t html "$LEDGER_SRC")"

cat > "$SITE/ledger/index.html" <<HTML
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>$led_title</title>
$STYLESHEET
</head>
<body>
<main class="prose">
$led_html
</main>
</body>
</html>
HTML

echo "Built:"
echo "  $SITE/index.html         ($(title "$CS_SRC"))"
echo "  $SITE/ledger/index.html  ($(title "$LEDGER_SRC"))"
