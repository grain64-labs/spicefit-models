#!/bin/sh
# Simulates every model in native ngspice and checks it against the numbers in its own header.
# Exit 0 only if every model ran without an ngspice error and its simulated error matches the stated one.
# Usage: ./run-all.sh        (set NGSPICE to the binary if it is not "ngspice")
NG="${NGSPICE:-ngspice}"
ROOT="$(cd "$(dirname "$0")" && pwd)"
fail=0; n=0
printf '%-22s %6s %12s %12s  %s\n' model points 'fit max %' 'held max %' result
for lib in "$ROOT"/models/*/*/*.lib; do
  dir="$(dirname "$lib")"; part="$(basename "$lib" .lib)"; n=$((n+1))
  out="$(cd "$dir" && "$NG" -b bench.cir 2>&1)"; rc=$?
  res="$(printf '%s\n' "$out" | awk -v libfile="$lib" -v rc="$rc" '
    BEGIN { while ((getline l < libfile) > 0) {
        if (l ~ /^\* point (fit|holdout) /) { split(l, a, " "); np++; role[np] = a[3]; cur[np] = a[4]; pt[np] = a[5] }
        if (l ~ /^\* error fit /) { split(l, a, " "); sfit = a[4] }
        if (l ~ /^\* error holdout /) { split(l, a, " "); shold = a[4] } } }
    /^y[0-9]+ = / { v[substr($1, 2) + 0] = $3 + 0; got++ }
    /[Ee]rror:|fatal|no such subckt|unknown subckt|Could not find/ { bad = 1 }
    END {
      for (i = 1; i <= np; i++) { if (!((i - 1) in v)) { miss = 1; continue }
        e = (v[i - 1] - pt[i]) / pt[i]; if (e < 0) e = -e; e *= 100
        if (role[i] == "fit") { if (e > mf) mf = e } else { if (e > mh) mh = e } }
      d1 = mf - sfit; if (d1 < 0) d1 = -d1; d2 = mh - shold; if (d2 < 0) d2 = -d2
      ok = (rc == 0 && !bad && !miss && np > 0 && d1 <= 0.05 && d2 <= 0.05)
      printf "%d %.2f %.2f %s", np, mf, mh, ok ? "ok" : "FAIL" }')"
  set -- $res
  printf '%-22s %6s %12s %12s  %s\n' "$part" "$1" "$2" "$3" "$4"
  case "$4" in ok) ;; *) fail=$((fail+1)); printf '%s\n' "$out" | tail -n 5 ;; esac
done
if [ "$n" -eq 0 ]; then echo "no models found"; exit 1; fi
if [ "$fail" -ne 0 ]; then echo "$fail of $n models FAILED"; exit 1; fi
echo "$n of $n models simulated in ngspice with no error"
