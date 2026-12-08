# Загружайте через source, чтобы функции и переменные остались в текущем терминале.

export PATH="${HOME}/.docker/bin:$PATH"

# Уникальный суффикс позволяет повторять показ без конфликтов с предыдущими заказами.
DEMO_RUN=$(uuidgen | tr '[:upper:]' '[:lower:]' | cut -c 1-8)
DEMO_MANAGEMENT_URL='http://127.0.0.1:8081'
DEMO_CALCULATOR_URL='http://127.0.0.1:8082'
DEMO_PRODUCT_URL='http://127.0.0.1:8083'
DEMO_INVENTORY_URL='http://127.0.0.1:8084'
DEMO_ORDER_URL='http://127.0.0.1:8085'
DEMO_NOTIFICATION_URL='http://127.0.0.1:8086'
DEMO_GRAPHQL_URL='http://127.0.0.1:8080/graphql'

# Функция печатает запрос, фактический HTTP-код и JSON, затем проверяет ожидаемый код.
# Последний ответ сохраняется в DEMO_RESPONSE, код — в DEMO_HTTP_CODE.
# Для GraphQL дополнительно проверяется отсутствие errors при HTTP 200.
demo_request() {
  local demo_method="$1"
  local demo_url="$2"
  local demo_expected="$3"
  local demo_raw
  shift 3
  demo_raw=$(curl --silent --show-error --max-time 140 \
    --request "$demo_method" --header 'Content-Type: application/json' \
    --write-out '\n%{http_code}' "$demo_url" "$@") || return 1
  DEMO_HTTP_CODE="${demo_raw##*$'\n'}"
  DEMO_RESPONSE="${demo_raw%$'\n'*}"
  printf '\n%s %s -> HTTP %s (ожидается %s)\n' \
    "$demo_method" "$demo_url" "$DEMO_HTTP_CODE" "$demo_expected"
  if [ -n "$DEMO_RESPONSE" ]; then
    printf '%s\n' "$DEMO_RESPONSE" | jq . || return 1
  fi
  if [ "$DEMO_HTTP_CODE" != "$demo_expected" ]; then
    printf 'Неожиданный HTTP-код. Остановите показ и проверьте ответ.\n' >&2
    return 1
  fi
  case "$demo_url" in
    */graphql)
      printf '%s\n' "$DEMO_RESPONSE" \
        | jq -e '((.errors // []) | length) == 0' >/dev/null || return 1
      ;;
  esac
}

# Дождаться готовности HTTP-сервиса; ошибка возвращается после 90 попыток.
demo_wait_ready() {
  local demo_ready_url="$1"
  local demo_attempt=0
  while [ "$demo_attempt" -lt 90 ]; do
    if curl --silent --fail --max-time 3 "$demo_ready_url/readyz" >/dev/null; then
      printf 'Готов: %s\n' "$demo_ready_url"
      return 0
    fi
    demo_attempt=$((demo_attempt + 1))
    sleep 1
  done
  printf 'Сервис не стал готов: %s\n' "$demo_ready_url" >&2
  return 1
}

# Дождаться асинхронного уведомления конкретного заказа, а не случайной старой записи.
demo_wait_notification() {
  local demo_event_id="${1}:created"
  local demo_event
  local demo_attempt=0
  while [ "$demo_attempt" -lt 90 ]; do
    demo_event=$(curl --silent --show-error --fail --max-time 5 \
      "$DEMO_NOTIFICATION_URL/notifications" \
      | jq -c --arg id "$demo_event_id" '.[] | select(.id == $id)') || return 1
    if [ -n "$demo_event" ]; then
      printf '%s\n' "$demo_event" | jq .
      return 0
    fi
    demo_attempt=$((demo_attempt + 1))
    sleep 1
  done
  printf 'Не доставлено уведомление: %s\n' "$demo_event_id" >&2
  return 1
}
