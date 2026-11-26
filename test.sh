TEST_NAME=gothi-copyparty
need_pkg gothi-copyparty
ok manifest test -f /opt/gothi/modules/copyparty/module.json
contains module-found "File server (switch)" sh -c 'PYTHONPATH=/opt/gothi/lib python3 -W ignore -m gothi --modules'
contains no-failures "0 failed" sh -c 'PYTHONPATH=/opt/gothi/lib python3 -W ignore -m gothi --modules'
# the commands of the manifest, as user (the server does not run as root): start, status, address, stop
contains start-and-status "up" sh -c 'su user -c "copyparty-share stop" >/dev/null 2>&1; su user -c "copyparty-share start" >/dev/null 2>&1; su user -c "copyparty-share status | grep -q ^Running" && echo up'
contains ready-answers "answers" sh -c 'su user -c "copyparty-share stop" >/dev/null 2>&1; su user -c "copyparty-share start" >/dev/null 2>&1; R=$(PYTHONPATH=/opt/gothi/lib python3 -W ignore -c "import json; print(json.load(open(\"/opt/gothi/modules/copyparty/module.json\"))[\"ready\"])"); n=0; until su user -c "$R"; do n=$((n+1)); [ $n -gt 60 ] && echo timeout && exit; sleep 1; done; echo answers'
contains info-is-an-address "http://" sh -c 'su user -c "copyparty-share url"'
contains stop-and-status "down" sh -c 'su user -c "copyparty-share stop" >/dev/null 2>&1; su user -c "copyparty-share status | grep -q ^Running" || echo down'
summary
