#!/bin/bash

#
# setup script for an ollama image containing a specific
# model which is given as commandline parameter.
#

export MODELTOLOAD="$1"

#-- first, start the ollama process
nohup >/dev/null 2>&1 /bin/ollama serve &

#-- wait a few seconds for ollama to come up and running
sleep 5

#-- then: pull the model
echo "**** pulling model '${MODELTOLOAD}' ****"
ollama pull ${MODELTOLOAD}
echo "Done."

