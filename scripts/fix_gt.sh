#!/usr/bin/env bash
# Usage: ./fix_gt.sh corridor1.txt ground_truth_repaired.tum
# Sets invalid quaternion values (magnitude above 1) to 0 and reorders w x y z to x y z w.
awk '{for(i=5;i<=8;i++) if($i>1||$i<-1) $i=0; print $1,$2,$3,$4,$6,$7,$8,$5}' "$1" > "$2"
