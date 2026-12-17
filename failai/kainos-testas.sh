#!/usr/bin/env bash

S=./kaina.sh
FAIL=0
kodas=0
./kaina.sh 2>/dev/null || kodas=$?
if [[ "$kodas" -ne 2 ]]; then
 echo "Klaida: Naudojimas "
 ((FAIL++))
fi

OUT=$(bash "$S" 0)
if [[ "$OUT" -ne 0 ]]; then
 echo "Klaida: $S 0"
 ((FAIL++))
fi
OUT=$(bash "$S" 30)
if [[ "$OUT" -ne 0 ]]; then
 echo "Klaida: $S 30"
 ((FAIL++))
fi
OUT=$(bash "$S" 31)
if [[ "$OUT" -ne 2 ]]; then
 echo "Klaida: $S 31"
 ((FAIL++))
fi
OUT=$(bash "$S" 120)
if [[ "$OUT" -ne 2 ]]; then
 echo "Klaida: $S 120"
 ((FAIL++))
fi
OUT=$(bash "$S" 121)
if [[ "$OUT" -ne 5 ]]; then
 echo "Klaida: $S 121"
 ((FAIL++))
fi

if [[ "$FAIL" -eq 0 ]]; then
 echo "Kainos patikros pavyko"
 exit 0
else 
 exit 1
fi


