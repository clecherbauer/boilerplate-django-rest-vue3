function plugin_name() {
  echo "frontend"
}

function cleanup() {
  [ -d node_modules ] || mkdir node_modules
  rm -Rf node_modules/*
}

function init() {
    update
}

function update() {
  cleanup
  docker-compose -f ../docker-alias.yml run -T --rm -w /app/frontend node npm install
}
