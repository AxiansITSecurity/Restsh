#!/usr/bin/env bash

# SPDX-License-Identifier: GPL-3.0-or-later
# (c) Axians IT Security GmbH
# Jürgen Mang <juergen.mang@sec.axians.de>
# https://www.axians.de/security
# https://github.com/AxiansITSecurity/Restsh

# Shortdesc: Triggers the pipeline for a project, requires a trigger token or an CI_JOB_TOKEN and does not work with a personal access token.
# Desc:
# Triggers the pipeline for a project, requires a trigger token or an CI_JOB_TOKEN and does not work with a personal access token.

# Strict error handling
set -eEu -o pipefail

# Debug mode
[ -n "${RESTSH_DEBUG+x}" ] && set -x

if [ -z "${RESTSH_PATH+x}" ]
then
    echo "Script must be run in the restsh environment."
    exit 1
fi

# Get options
VARIABLES=()
RAW=0
while getopts ':rs:' OPTION
do
    case "$OPTION" in
        s) VARIABLES+=("$OPTARG") ;;
        r) RAW=1 ;;
        *) OPTION="invalid"; break ;;
    esac
done
shift "$((OPTIND -1))"

if [ $# -lt 2 ] || [ "$OPTION" = "invalid" ]
then
    exec 1>&2
    _restsh.help.shortdesc.get "$0"
    echo "Usage: $(basename "$0") [options...] <project path> <branch>"
    echo "Options:"
    echo "    -r                  Show raw result."
    echo "    -s \"key=value\"    Set pipeline variable."
    echo ""
    echo "Set the environment variable TRIGGER_TOKEN to a valid trigger token or an CI_JOB_TOKEN."
    exit 2
fi

restsh.util.check.string "project" "$1"; PROJECT=$1
restsh.util.check.string "branch" "$2"; BRANCH=$2
restsh.util.check.isnumber "$PROJECT" || PROJECT=$(restsh.util.urlencode "$PROJECT")

if [ -z "${TRIGGER_TOKEN:-}" ]
then
    echo_err "You must set the environment variable TRIGGER_TOKEN to a valid trigger token or an CI_JOB_TOKEN."
    exit 1
fi

create_data() {
    VARIABLES+=("CI_COMMIT_BRANCH=$BRANCH" "CI_PIPELINE_SOURCE=trigger")
    printf '%s\n' "${VARIABLES[@]}" |
    JQ -Rn --arg branch "$BRANCH" --arg token "$TRIGGER_TOKEN" '
    {
        ref: $branch,
        token: $token,
        variables: [inputs | capture("(?<key>[^=]+)=(?<value>.*)")] | from_entries
    }'
}

if RESULT=$(create_data | POST "${GITLAB_API_PREFIX}/projects/${PROJECT}/trigger/pipeline")
then
    if [ "$RAW" -eq 1 ]
    then
        JQ "." <<< "$RESULT"
    else
        echo_ok -n "Pipeline triggered: "
        JQ -r ".web_url" <<< "$RESULT"
    fi
    exit 0
fi

exit 1
