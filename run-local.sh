#!/bin/sh
set -eu

project_dir=$(CDPATH= cd "$(dirname "$0")" && pwd)
env_file="$project_dir/.env"

if [ ! -f "$env_file" ]; then
    printf '%s\n' 'Arquivo .env nao encontrado. Copie .env.example para .env.' >&2
    exit 1
fi

cr=$(printf '\r')
while IFS= read -r line || [ -n "$line" ]; do
    line=${line%"$cr"}
    case "$line" in ''|'#'*) continue ;; esac
    case "$line" in
        *=*) name=${line%%=*}; value=${line#*=} ;;
        *) printf 'Linha invalida no .env. Use KEY=value.\n' >&2; exit 1 ;;
    esac
    case "$name" in
        ''|[!A-Z]*|*[!A-Z0-9_]*)
            printf 'Nome de variavel invalido no .env: %s\n' "$name" >&2
            exit 1 ;;
    esac
    export "$name=$value"
done < "$env_file"

case "${APP_MODE:-}" in
    aws|mock) ;;
    *) printf '%s\n' 'Defina APP_MODE=aws ou APP_MODE=mock no .env.' >&2; exit 1 ;;
esac

if ! command -v mvn >/dev/null 2>&1; then
    printf '%s\n' 'Maven nao encontrado no PATH.' >&2
    exit 1
fi

printf 'Iniciando Vignette com APP_MODE=%s\n' "$APP_MODE"
cd "$project_dir"
exec mvn jetty:run
