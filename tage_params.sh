#!/bin/bash

TRACE_FILE="./gcc_test_trace.gz"
TRACE_NAME="gcc_test_trace"

BLOCK_SZ=10000
TOTAL_INST_COUNT=400000

LOGLB=6
NUMG=8
LOGG=11
LOGB=12
TAGW=11
GHIST=100
LOGP1=14
GHIST1=6

echo "Compiling"

./compile cbp -DPREDICTOR="tage<$LOGLB,$NUMG,$LOGG,$LOGB,$TAGW,$GHIST,$LOGP1,$GHIST1>"

echo "Finished Compiling"

./cbp $TRACE_FILE $TRACE_NAME $BLOCK_SZ $TOTAL_INST_COUNT >> tmp.txt

cat tmp.txt | awk -F ',' '{print $1}'


# while [ 1 ]
# do
#     ./compile cbp -DPREDICTOR="tage<$LOGLB, $NUMG, $LOGG $LOGB, $TAGW, $GHIST, $LOGP1, $GHIST1>"

#     echo "./cbp $TRACE_FILE $TRACE_NAME $BLOCK_SZ $TOTAL_INST_COUNT > tmp.txt"

#     cat tmp.txt | awk -F ',' '{ " " $1}' | sort -g | head
# done
