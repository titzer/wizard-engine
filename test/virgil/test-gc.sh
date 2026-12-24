#!/usr/bin/env bash

SOURCE="${BASH_SOURCE[0]}"
while [ -h "$SOURCE" ]; do
  HERE="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"
  SOURCE="$(readlink "$SOURCE")"
  [[ $SOURCE != /* ]] && SOURCE="$HERE/$SOURCE"
done
HERE="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"

. $HERE/../common.sh virgil-gc

make_binary wizeng || exit $?

CMD="$WIZENG_LOC/$BINARY $WIZENG_OPTS --ext:gc "

TESTS="$@"

cd $HERE
if [ "$TESTS" =  "" ]; then
    for dir in bin-gc; do
	TESTS=$(ls $dir/*.bin.wast)
    done
fi

print_testing

BATCHING=1000

if [ "$TEST_TARGET" = v3i ]; then
    BATCHING=200
fi

LOG=$T/virgil-gc.sh.log
if [ $PROGRESS_PIPE = 1 ]; then
    run_batched $BATCHING "$CMD" $TESTS | tee $LOG | $PROGRESS
else
    run_batched $BATCHING "$CMD" $TESTS | tee $LOG
fi
