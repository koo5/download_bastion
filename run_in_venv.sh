#!/usr/bin/env bash
# STALE: runs the service on the host, outside docker, with ../env, which hardcodes
# host-network defaults (RABBITMQ_URL='localhost:5672', ...). They don't follow
# docker_scripts/lib/_run.py's flags (e.g. --rabbitmq_port). Not maintained.
DIR="$(realpath "$( dirname "${BASH_SOURCE[0]}" )")";cd $DIR

. ./venv/bin/activate
. ../env; ./start.sh

