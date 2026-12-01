#!/usr/bin/env bash
# Build-dependent ship gates: one build, one server, gates in sequence (they share its state). Called by `.agents/ship/guide.md` step 5.
#   start                      build, start the server, run every gate in order
#   start "<gate>..." [<filter>...]  same, running only those gates (filter: test file, name, project); `none` runs no gate
#   stop                       stop the server
set -u
logs="$(git rev-parse --git-dir)/ship-check"
pidfile="$(git rev-parse --git-dir)/ship-runtime.pid"
mkdir -p "$logs"

{{TEST_ENV — the single source of the test server's env, also read by the e2e config, e.g. `set -a; . ./.env.test; set +a`}}

build() { {{BUILD with the test env, e.g. `pnpm build`}}; }
serve() { {{START from that build on $PORT, e.g. `pnpm start --port "$PORT"`}}; }
ready() { {{exit 0 once the server answers, e.g. `curl -fs "http://localhost:$PORT/health" >/dev/null`}}; }

gates="{{GATE_NAMES in run order, e.g. size e2e zap}}"
{{ONE_FUNCTION_PER_GATE, reusing the server on $PORT and passing "$@" as the filter, e.g.
gate_size() { pnpm size-limit; }
gate_e2e() { BASE_URL="http://localhost:$PORT" pnpm playwright test "$@"; }
gate_zap() { docker run --rm --network host zaproxy/zap-stable zap-baseline.py -t "http://localhost:$PORT"; }}}

stop() {
  [ -f "$pidfile" ] || return 0
  kill -- -"$(cat "$pidfile")" 2>/dev/null
  rm -f "$pidfile"
}

start() {
  stop
  local only=${1:-}
  [ $# -gt 0 ] && shift
  build >"$logs/build.log" 2>&1 || { echo "build: FAIL — $logs/build.log"; exit 1; }
  PORT=$(python3 -c 'import socket; s = socket.socket(); s.bind(("", 0)); print(s.getsockname()[1])')
  export PORT
  set -m
  serve >"$logs/server.log" 2>&1 &
  echo $! >"$pidfile"
  set +m
  for _ in $(seq 120); do ready && break; sleep 1; done
  ready || { echo "server: FAIL — $logs/server.log"; stop; exit 1; }
  local failed=0 g
  for g in ${only:-$gates}; do
    [ "$g" = none ] && continue
    if "gate_$g" "$@" >"$logs/$g.log" 2>&1; then echo "$g: pass"; else echo "$g: FAIL — $logs/$g.log"; failed=1; fi
  done
  echo "port=$PORT"
  return $failed
}

case ${1:-} in
  start) shift; start "$@" ;;
  stop) stop ;;
  *) echo "usage: $0 start [\"<gate>...\"|none [<filter>...]] | stop" >&2; exit 2 ;;
esac
