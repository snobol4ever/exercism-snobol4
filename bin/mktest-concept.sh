#!/usr/bin/env bash

# Synopsis:
# Write test.sno for a concept exercise from its test cases.
#
# A concept exercise has no canonical data in problem-specifications, so its
# cases are in the exercise itself, in .meta/tests.json. That file has the
# layout of a canonical-data.json: a "cases" list in which every case has a
# "description", a "property", an "input" object, and an "expected" value.
# A case also has a "task", the number of the task in .docs/instructions.md
# that it tests. Keep the cases in the order of the tasks. Most exercises
# have one property for each task; a few build one property up over all
# their tasks.
#
# The file is written by bin/mktest.sno, the generator of the practice
# exercises too (see bin/mktest-practice.sh), so both kinds of test.sno have
# the same layout. Run this with CSNOBOL4 as snobol4 on your PATH. The
# generator reads JSON with CSNOBOL4's json.sno, in the version of
# philbudne/csnobol4#6: until a release has it, set SNOLIB to the snolib
# folder of that source.

# Example:
# ./bin/mktest-concept.sh lasagna          # one exercise
# ./bin/mktest-concept.sh                  # every concept exercise

cd "$(dirname "$0")/.." || exit 1
status=0

if (( $# == 0 )); then
    set -- exercises/concept/*/
fi

for name in "$@"; do
    slug=$(basename "${name}")
    dir="exercises/concept/${slug}"
    cases="${dir}/.meta/tests.json"
    if [[ ! -f ${cases} ]]; then
        echo "mktest-concept.sh: ${cases} not found" >&2
        status=1
        continue
    fi
    tmpdir=$(mktemp -d)
    mkdir -p "${tmpdir}/specs/exercises/${slug}" "${tmpdir}/out/${slug}/.meta"
    cp "${cases}" "${tmpdir}/specs/exercises/${slug}/canonical-data.json"
    : > "${tmpdir}/out/${slug}/.meta/tests.toml"
    if bin/mktest.sno "${tmpdir}/specs" "${tmpdir}/out/${slug}"; then
        cp "${tmpdir}/out/${slug}/test.sno" "${dir}/test.sno"
    else
        status=1
    fi
    rm -rf "${tmpdir}"
done

exit $status
