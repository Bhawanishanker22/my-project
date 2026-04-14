#!/bin/bash

for i in $(seq 120 -1 1); do
  DATE=$(date -d "$i days ago" +"%Y-%m-%d")
  
  SKIP=$((RANDOM % 10))
  if [ $SKIP -lt 3 ]; then
    continue
  fi

  RANGE=$((RANDOM % 2))
  
  if [ $RANGE -eq 0 ]; then
    NUM_COMMITS=$(( (RANDOM % 3) + 3 ))
  else
    NUM_COMMITS=$(( (RANDOM % 4) + 6 ))
  fi

  for j in $(seq 1 $NUM_COMMITS); do
    HOUR=$(( (RANDOM % 12) + 9 ))
    TIMESTAMP="${DATE}T$(printf '%02d' $HOUR):$(printf '%02d' $((RANDOM % 60))):00"
    
    echo "[$TIMESTAMP] commit $j" >> activity.log
    git add activity.log
    
    GIT_AUTHOR_DATE="$TIMESTAMP" \
    GIT_COMMITTER_DATE="$TIMESTAMP" \
    git commit -m "chore: update log $DATE-$j" --quiet
  done

  echo "✓ $DATE → $NUM_COMMITS commits"
done

echo ""
echo "✅ Done! Now push with: git push origin main"
