#!/bin/sh
# Starts the server as the unprivileged user "node". Only this script runs as root: Home Assistant
# hands the HA app a data folder and an options file that belong to root (and a restored backup can
# hold files of an earlier, root-owned version), so they are made accessible first.
set -eu

data=${OPENPARCELS_DATA_DIR:-/data/open-parcels}
mkdir -p "$data"
find "$data" ! -user node -exec chown -h node:node {} +

# Home Assistant writes the options anew, readable by root only, on every start.
if [ -f /data/options.json ]; then
  chgrp node /data/options.json
  chmod 640 /data/options.json
fi

exec setpriv --reuid=node --regid=node --init-groups --no-new-privs "$@"
