#!/usr/bin/env bash
# awk — line-oriented mini-language. Splits each line into fields ($1, $2, …).

data=$(mktemp)
cat > "$data" <<'EOF'
Ada      97 maths
Linus    88 cs
Grace    95 cs
Donald   91 maths
EOF

echo "== name and grade only =="
awk '{print $1, $2}' "$data"

echo "== filter by field value =="
awk '$3 == "cs"' "$data"

echo "== with arithmetic =="
awk '{total += $2; count++} END {printf "average: %.2f\n", total/count}' "$data"

echo "== custom delimiter (CSV-like) =="
echo "ada,97,maths" | awk -F',' '{print "name=" $1 "  score=" $2}'

echo "== BEGIN / END for headers and footers =="
awk 'BEGIN {print "name\tscore"}
     {print $1 "\t" $2}
     END {print "(rows: " NR ")"}' "$data"

# awk vs cut/sort/uniq — there's a lot of overlap; pick whichever is clearer.
echo "== cut/sort/uniq pipeline =="
cut -d' ' -f1 "$data" | sort | uniq -c

rm -f "$data"
