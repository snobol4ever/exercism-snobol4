#!/usr/bin/env bash

# Synopsis:
# Write test.sno for a practice exercise from its canonical data.
#
# A practice exercise's cases are in problem-specifications, in
# exercises/<slug>/canonical-data.json. The cases that the exercise's
# .meta/tests.toml marks include = false, and the cases that a later case
# reimplements, are left out.
#
# Some test.sno files are not generated, and this script leaves them alone:
# circular-buffer was written by hand (its expected values are objects),
# matching-brackets has no tests.toml, and bob, collatz-conjecture, pangram
# and sgf-parsing were edited by hand after they were generated. Name one of
# them with --force to generate it anyway.
#
# The file is written by bin/mktest.sno, the generator of the concept
# exercises too (see bin/mktest-concept.sh), so both kinds of test.sno have
# the same layout. Run this with CSNOBOL4 as snobol4 on your PATH. The
# generator reads JSON with CSNOBOL4's json.sno, in the version of
# philbudne/csnobol4#6: until a release has it, set SNOLIB to the snolib
# folder of that source. problem-specifications is looked for beside the
# track, in ../problem-specifications; set PROBLEM_SPECIFICATIONS to use
# another clone.

# Example:
# ./bin/mktest-practice.sh leap            # one exercise
# ./bin/mktest-practice.sh                 # every practice exercise
# ./bin/mktest-practice.sh --force bob     # one that is not generated

cd "$(dirname "$0")/.." || exit 1
specs=${PROBLEM_SPECIFICATIONS:-../problem-specifications}
not_generated=" circular-buffer matching-brackets bob collatz-conjecture pangram sgf-parsing "
status=0

force=0
if [[ $1 == --force ]]; then
    force=1
    shift
fi

if [[ ! -d ${specs}/exercises ]]; then
    echo "mktest-practice.sh: ${specs} is not a clone of problem-specifications" >&2
    exit 1
fi

if (( $# == 0 )); then
    set -- exercises/practice/*/
fi

for name in "$@"; do
    slug=$(basename "${name}")
    dir="exercises/practice/${slug}"
    if [[ ! -d ${dir} ]]; then
        echo "mktest-practice.sh: ${dir} not found" >&2
        status=1
        continue
    fi
    if (( ! force )) && [[ ${not_generated} == *" ${slug} "* ]]; then
        echo "mktest-practice.sh: ${slug} is not generated; left alone"
        continue
    fi
    bin/mktest.sno "${specs}" "${dir}" || status=1
done

exit $status
