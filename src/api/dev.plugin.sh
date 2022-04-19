function plugin_name() {
  echo "api"
}

function cleanup() {
    [ -d .pydeps ] || mkdir .pydeps
    rm -Rf .pydeps/*
}

function init() {
    update
}

function update() {
  cleanup
  docker-compose -f ../docker-alias.yml run -T --rm -w /app/api python pip3 install --target ".pydeps" --upgrade -r requirements.txt
}
