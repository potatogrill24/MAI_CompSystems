~~~bash
# Команды для Terminal на macOS, стандартной оболочки zsh или установленного bash.
# Выполняйте их по порядку в одном окне: следующие шаги используют сохранённые переменные.
# Нужны копия репозитория, Homebrew и Docker Desktop; путь ниже замените своим.
# Если команды завершились ошибкой, исправьте причину перед переходом к следующему шагу.
cd "$HOME/code/MAI_CompSystems"

# Установить jq для чтения JSON и Go для запуска модульных тестов, если их ещё нет.
command -v jq >/dev/null 2>&1 || brew install jq
command -v go >/dev/null 2>&1 || brew install go

# Открыть Docker Desktop. Дождаться его запуска и успешного выполнения docker info.
open -a Docker
docker info
docker compose version
go version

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
  local demo_event_id="$1:created"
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

# ПЕРВОЕ ЗАДАНИЕ: Management, работы, предшественники и миллион расчётов.
# Собрать образ и запустить только необходимые сервисы, включая PostgreSQL.
docker compose up -d --build --wait --wait-timeout 300 management calculator
docker compose ps management calculator postgres
demo_request GET "$DEMO_MANAGEMENT_URL/readyz" 200
demo_request GET "$DEMO_CALCULATOR_URL/readyz" 200

# Создать проект с полями из задания. Ожидается HTTP 201 и пустой массив works.
demo_request POST "$DEMO_MANAGEMENT_URL/projects" 201 \
  --data '{"order_name":"Изготовить изделие","start_date":"01-01-2022"}'
DEMO_PROJECT_ID=$(printf '%s' "$DEMO_RESPONSE" | jq -er '.id')
DEMO_PROJECT_URL="$DEMO_MANAGEMENT_URL/projects/$DEMO_PROJECT_ID"

# Изменить название и дату. Ожидается HTTP 200 с обновлёнными полями.
demo_request PATCH "$DEMO_PROJECT_URL" 200 \
  --data '{"order_name":"Изготовить опытный образец","start_date":"02-01-2022"}'

# Создать работу 1: длительность 2, ресурс 6. Ожидается HTTP 201.
demo_request POST "$DEMO_PROJECT_URL/works" 201 \
  --data '{"task":"Подготовить корпус","duration":2,"resource":6}'

# Создать работу 2: длительность 3, ресурс 4. Ожидается HTTP 201.
demo_request POST "$DEMO_PROJECT_URL/works" 201 \
  --data '{"task":"Подготовить электронику","duration":3,"resource":4}'

# Создать работу 3: длительность 4, ресурс 10. Ожидается HTTP 201.
demo_request POST "$DEMO_PROJECT_URL/works" 201 \
  --data '{"task":"Собрать изделие","duration":4,"resource":10}'

# Сборка зависит от работ 1 и 2. Предшественники заменяются целиком.
demo_request PUT "$DEMO_PROJECT_URL/works/3/predecessors" 200 \
  --data '{"pred":[1,2]}'
demo_request GET "$DEMO_PROJECT_URL" 200

# Показать фактическое хранение проекта и трёх работ в PostgreSQL.
docker compose exec -T postgres psql -U mai -d mai \
  -c "SELECT id, data->>'order_name' AS order_name, jsonb_array_length(data->'works') AS work_count FROM projects WHERE id=$DEMO_PROJECT_ID;"

# Рассчитать ровно миллион кандидатов двумя горутинами. iterations по умолчанию 1000000.
# Ожидается duration=7: работы 1 и 2 идут одновременно, затем выполняется сборка.
demo_request POST "$DEMO_PROJECT_URL/calculate" 200 \
  --data '{"workers":2,"seed":42}'
printf '%s\n' "$DEMO_RESPONSE" \
  | jq -e '.duration == 7 and .iterations == 1000000 and .workers == 2'
DEMO_RESULT_TWO_WORKERS="$DEMO_RESPONSE"

# Повторить расчёт с одной горутиной и тем же seed. Расписание должно совпасть.
demo_request POST "$DEMO_PROJECT_URL/calculate" 200 \
  --data '{"workers":1,"seed":42}'
test "$(printf '%s' "$DEMO_RESULT_TWO_WORKERS" | jq -cS 'del(.workers)')" \
  = "$(printf '%s' "$DEMO_RESPONSE" | jq -cS 'del(.workers)')"

# Проверить именно ограничение ресурса: две независимые работы требуют по 6 единиц.
# Вместе им нужно 12 > 10, поэтому ожидается duration=5, а не 3.
demo_request POST "$DEMO_CALCULATOR_URL/calculate" 200 \
  --data '{"works":[{"id":1,"task":"A","duration":2,"resource":6},{"id":2,"task":"B","duration":3,"resource":6}],"workers":2,"seed":42}'
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.duration == 5 and .iterations == 1000000'

# Попытка создать цикл 1 -> 3 -> 1. Ожидается HTTP 400; изменение не сохранится.
demo_request PUT "$DEMO_PROJECT_URL/works/1/predecessors" 400 \
  --data '{"pred":[3]}'

# Ресурс 11 недопустим. Ожидается HTTP 400, работа не добавится.
demo_request POST "$DEMO_PROJECT_URL/works" 400 \
  --data '{"task":"Некорректная работа","duration":1,"resource":11}'

# На работу 1 ещё ссылается сборка. Ожидается HTTP 400.
demo_request DELETE "$DEMO_PROJECT_URL/works/1" 400

# Сначала удалить сборку. Ожидается HTTP 204; после этого остаются две работы.
demo_request DELETE "$DEMO_PROJECT_URL/works/3" 204
demo_request GET "$DEMO_PROJECT_URL" 200
printf '%s\n' "$DEMO_RESPONSE" | jq -e '(.works | length) == 2'

# Удалить весь демонстрационный проект и получить HTTP 404 при повторном чтении.
demo_request DELETE "$DEMO_PROJECT_URL" 204
demo_request GET "$DEMO_PROJECT_URL" 404

# Показать код пула горутин, ожидания результатов и выбора лучшего расписания.
sed -n '209,249p' internal/scheduler/scheduler.go

# Запустить тесты первой задачи. Ожидается PASS, в том числе TestMillionSequences.
go test -race -v ./internal/scheduler ./internal/management

# ЛАБОРАТОРНАЯ 2: REST API Product, Inventory, Order и Notification.
# Запустить оставшиеся сервисы и инфраструктуру; все десять контейнеров должны быть healthy.
docker compose up -d --wait --wait-timeout 300
docker compose ps
DEMO_PRODUCT_CODE="product-$DEMO_RUN"
DEMO_ORDER_LAB2="order2-$DEMO_RUN"
DEMO_MANUAL_NOTIFICATION="manual-$DEMO_RUN"
DEMO_DATE=$(date '+%Y-%m-%d')
DEMO_TIMESTAMP=$(date -u '+%Y-%m-%dT%H:%M:%SZ')

# Создать товар в Product. Это ещё не добавляет остаток на склад.
demo_request POST "$DEMO_PRODUCT_URL/products" 201 \
  --data "$(jq -nc --arg code "$DEMO_PRODUCT_CODE" \
    '{code:$code,name:"Прибор",weight:1.5,description:"Демонстрационный товар"}')"
demo_request GET "$DEMO_PRODUCT_URL/products/$DEMO_PRODUCT_CODE" 200
demo_request GET "$DEMO_PRODUCT_URL/products" 200

# Изменить товар. PUT заменяет редактируемые поля.
demo_request PUT "$DEMO_PRODUCT_URL/products/$DEMO_PRODUCT_CODE" 200 \
  --data '{"name":"Прибор","weight":1.7,"description":"Описание после изменения"}'

# Отдельно создать складскую запись: 10 доступных единиц по 125.50.
demo_request POST "$DEMO_INVENTORY_URL/inventory" 201 \
  --data "$(jq -nc --arg code "$DEMO_PRODUCT_CODE" \
    '{code:$code,name:"Прибор",quantity:10,cost:"125.50"}')"
demo_request GET "$DEMO_INVENTORY_URL/inventory/$DEMO_PRODUCT_CODE" 200

# Изменить цену и прочитать результат. quantity задаёт абсолютный доступный остаток.
demo_request PUT "$DEMO_INVENTORY_URL/inventory/$DEMO_PRODUCT_CODE" 200 \
  --data '{"name":"Прибор","quantity":10,"cost":"130.00"}'

# Создать заказ на 3 единицы. В итоговой реализации уже работает интеграция лабораторной 3.
demo_request POST "$DEMO_ORDER_URL/orders" 201 \
  --data "$(jq -nc --arg code "$DEMO_ORDER_LAB2" --arg product "$DEMO_PRODUCT_CODE" \
    --arg date "$DEMO_DATE" \
    '{code:$code,date:$date,items:[{product_code:$product,quantity:3}]}')"
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.status == "confirmed"'
demo_request GET "$DEMO_ORDER_URL/orders/$DEMO_ORDER_LAB2" 200
demo_request PATCH "$DEMO_ORDER_URL/orders/$DEMO_ORDER_LAB2" 200 \
  --data '{"date":"2026-12-09"}'

# Показать товар и склад в PostgreSQL, заказ с позициями — в MongoDB.
docker compose exec -T postgres psql -U mai -d mai \
  -c "SELECT * FROM products WHERE code='$DEMO_PRODUCT_CODE'; SELECT * FROM stock WHERE code='$DEMO_PRODUCT_CODE';"
docker compose exec -T mongo mongosh order --quiet \
  --eval "db.orders.findOne({_id:'$DEMO_ORDER_LAB2'})"

# Продемонстрировать собственный REST API журнала, создав сообщение вручную.
demo_request POST "$DEMO_NOTIFICATION_URL/notifications" 201 \
  --data "$(jq -nc --arg id "$DEMO_MANUAL_NOTIFICATION" --arg date "$DEMO_TIMESTAMP" \
    '{id:$id,type:"manual.demo",description:"Ручная запись для лабораторной 2",date:$date}')"
demo_request GET "$DEMO_NOTIFICATION_URL/notifications/$DEMO_MANUAL_NOTIFICATION" 200
demo_request PUT "$DEMO_NOTIFICATION_URL/notifications/$DEMO_MANUAL_NOTIFICATION" 200 \
  --data "$(jq -nc --arg date "$DEMO_TIMESTAMP" \
    '{type:"manual.updated",description:"Изменённая запись",date:$date}')"
demo_request DELETE "$DEMO_NOTIFICATION_URL/notifications/$DEMO_MANUAL_NOTIFICATION" 204
demo_request GET "$DEMO_NOTIFICATION_URL/notifications/$DEMO_MANUAL_NOTIFICATION" 404

# Отменить заказ: товар должен вернуться, доступный остаток снова 10.
# Товар и складскую запись оставляем для следующей лабораторной.
demo_request DELETE "$DEMO_ORDER_URL/orders/$DEMO_ORDER_LAB2" 204
demo_request GET "$DEMO_ORDER_URL/orders/$DEMO_ORDER_LAB2" 404
demo_request GET "$DEMO_INVENTORY_URL/inventory/$DEMO_PRODUCT_CODE" 200
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.quantity == 10'

# ЛАБОРАТОРНАЯ 3: синхронный REST-запрос к складу и асинхронное событие RabbitMQ.
DEMO_ORDER_LAB3="order3-$DEMO_RUN"
DEMO_ORDER_REJECTED="rejected-$DEMO_RUN"
DEMO_ORDER_DEFERRED="deferred-$DEMO_RUN"

# Создать заказ на 3 единицы и увидеть уменьшение остатка с 10 до 7.
demo_request POST "$DEMO_ORDER_URL/orders" 201 \
  --data "$(jq -nc --arg code "$DEMO_ORDER_LAB3" --arg product "$DEMO_PRODUCT_CODE" \
    --arg date "$DEMO_DATE" \
    '{code:$code,date:$date,items:[{product_code:$product,quantity:3}]}')"
demo_request GET "$DEMO_INVENTORY_URL/inventory/$DEMO_PRODUCT_CODE" 200
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.quantity == 7'

# Повторить уже выполненный резерв с тем же кодом: повторного списания быть не должно.
demo_request POST "$DEMO_INVENTORY_URL/reservations" 200 \
  --data "$(jq -nc --arg code "$DEMO_ORDER_LAB3" --arg product "$DEMO_PRODUCT_CODE" \
    '{order_code:$code,items:[{product_code:$product,quantity:3}]}')"
demo_request GET "$DEMO_INVENTORY_URL/inventory/$DEMO_PRODUCT_CODE" 200
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.quantity == 7'

# Заказать 8 при остатке 7: ожидается HTTP 409 и статус rejected, остаток сохраняется.
demo_request POST "$DEMO_ORDER_URL/orders" 409 \
  --data "$(jq -nc --arg code "$DEMO_ORDER_REJECTED" --arg product "$DEMO_PRODUCT_CODE" \
    --arg date "$DEMO_DATE" \
    '{code:$code,date:$date,items:[{product_code:$product,quantity:8}]}')"
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.status == "rejected"'
demo_request GET "$DEMO_INVENTORY_URL/inventory/$DEMO_PRODUCT_CODE" 200
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.quantity == 7'

# Дождаться события именно нашего подтверждённого заказа и показать документ в MongoDB.
demo_wait_notification "$DEMO_ORDER_LAB3"
docker compose exec -T mongo mongosh notification --quiet \
  --eval "db.notifications.findOne({_id:'$DEMO_ORDER_LAB3:created'})"

# Показать устойчивую очередь RabbitMQ; ноль готовых сообщений допустим после их обработки.
docker compose exec -T rabbitmq rabbitmqctl list_queues name durable messages_ready messages_unacknowledged

# Временно остановить только брокер этого Compose-проекта.
# Если прервали показ на этом месте, восстановите его командой docker compose start rabbitmq.
docker compose stop rabbitmq

# Создать ещё один заказ: склад работает, поэтому заказ подтверждается даже без RabbitMQ.
demo_request POST "$DEMO_ORDER_URL/orders" 201 \
  --data "$(jq -nc --arg code "$DEMO_ORDER_DEFERRED" --arg product "$DEMO_PRODUCT_CODE" \
    --arg date "$DEMO_DATE" \
    '{code:$code,date:$date,items:[{product_code:$product,quantity:1}]}')"
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.status == "confirmed"'

# В MongoDB ожидается status=confirmed и event_pending=true: отправка ещё не завершена.
docker compose exec -T mongo mongosh order --quiet \
  --eval "db.orders.findOne({_id:'$DEMO_ORDER_DEFERRED'},{status:1,event_pending:1})"

# Восстановить брокер и дождаться автоматической доставки без повторного создания заказа.
docker compose up -d --wait --wait-timeout 180 rabbitmq
demo_wait_notification "$DEMO_ORDER_DEFERRED"

# Отменить оба подтверждённых и один отклонённый заказ. Остаток должен снова стать 10.
demo_request DELETE "$DEMO_ORDER_URL/orders/$DEMO_ORDER_DEFERRED" 204
demo_request DELETE "$DEMO_ORDER_URL/orders/$DEMO_ORDER_LAB3" 204
demo_request DELETE "$DEMO_ORDER_URL/orders/$DEMO_ORDER_REJECTED" 204
demo_request GET "$DEMO_INVENTORY_URL/inventory/$DEMO_PRODUCT_CODE" 200
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.quantity == 10'

# Удалить демонстрационный товар и складскую запись, теперь активных резервов нет.
demo_request DELETE "$DEMO_PRODUCT_URL/products/$DEMO_PRODUCT_CODE" 204
demo_request DELETE "$DEMO_INVENTORY_URL/inventory/$DEMO_PRODUCT_CODE" 204

# ЛАБОРАТОРНАЯ 4: GraphQL объединяет REST API Product и Order.
DEMO_GRAPH_PRODUCT="graphql-product-$DEMO_RUN"
DEMO_GRAPH_ORDER="graphql-order-$DEMO_RUN"

# Показать схему: Query, Mutation, Product, Order и вложенное поле OrderItem.product.
cat docs/schema.graphql

# Создать товар через GraphQL-мутацию. Функция проверяет HTTP 200 и отсутствие errors.
demo_request POST "$DEMO_GRAPHQL_URL" 200 \
  --data "$(jq -nc --arg code "$DEMO_GRAPH_PRODUCT" \
    '{query:"mutation($input:ProductInput!){createProduct(input:$input){code name weight}}",variables:{input:{code:$code,name:"Товар GraphQL",weight:2.5,description:"Создан мутацией"}}}')"

# Изменить товар через GraphQL.
demo_request POST "$DEMO_GRAPHQL_URL" 200 \
  --data "$(jq -nc --arg code "$DEMO_GRAPH_PRODUCT" \
    '{query:"mutation($input:ProductInput!){updateProduct(input:$input){code name weight description}}",variables:{input:{code:$code,name:"Товар GraphQL",weight:2.7,description:"Изменён мутацией"}}}')"

# Inventory не включён в GraphQL по заданию, поэтому склад подготавливаем через REST.
demo_request POST "$DEMO_INVENTORY_URL/inventory" 201 \
  --data "$(jq -nc --arg code "$DEMO_GRAPH_PRODUCT" \
    '{code:$code,name:"Товар GraphQL",quantity:10,cost:"250.00"}')"

# Создать заказ через GraphQL: он всё равно проходит через Order, Inventory и RabbitMQ.
demo_request POST "$DEMO_GRAPHQL_URL" 200 \
  --data "$(jq -nc --arg code "$DEMO_GRAPH_ORDER" --arg product "$DEMO_GRAPH_PRODUCT" \
    --arg date "$DEMO_DATE" \
    '{query:"mutation($input:OrderInput!){createOrder(input:$input){code date status items{quantity cost}}}",variables:{input:{code:$code,date:$date,items:[{product_code:$product,quantity:2}]}}}')"
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.data.createOrder.status == "confirmed"'

# Одним запросом получить заказ из Order и название с весом товара из Product.
demo_request POST "$DEMO_GRAPHQL_URL" 200 \
  --data "$(jq -nc --arg order "$DEMO_GRAPH_ORDER" --arg product "$DEMO_GRAPH_PRODUCT" \
    '{query:"query($order:String!,$product:String!){order(code:$order){code date status items{quantity cost product{code name weight description}}} product(code:$product){code name}}",variables:{order:$order,product:$product}}')"
printf '%s\n' "$DEMO_RESPONSE" \
  | jq -e --arg code "$DEMO_GRAPH_PRODUCT" '.data.order.items[0].product.code == $code'

# Убедиться, что реальный склад уменьшился с 10 до 8, и дождаться уведомления.
demo_request GET "$DEMO_INVENTORY_URL/inventory/$DEMO_GRAPH_PRODUCT" 200
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.quantity == 8'
demo_wait_notification "$DEMO_GRAPH_ORDER"

# Изменить дату заказа через GraphQL.
demo_request POST "$DEMO_GRAPHQL_URL" 200 \
  --data "$(jq -nc --arg code "$DEMO_GRAPH_ORDER" \
    '{query:"mutation($code:String!,$date:String!){updateOrder(code:$code,date:$date){code date status}}",variables:{code:$code,date:"2026-12-10"}}')"

# Отменить заказ через GraphQL. В нормальном состоянии склада товар возвращается сразу.
demo_request POST "$DEMO_GRAPHQL_URL" 200 \
  --data "$(jq -nc --arg code "$DEMO_GRAPH_ORDER" \
    '{query:"mutation($code:String!){deleteOrder(code:$code)}",variables:{code:$code}}')"
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.data.deleteOrder == true'
demo_request GET "$DEMO_INVENTORY_URL/inventory/$DEMO_GRAPH_PRODUCT" 200
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.quantity == 10'

# Удалить товар через GraphQL, проверить его отсутствие через REST и удалить складскую запись.
demo_request POST "$DEMO_GRAPHQL_URL" 200 \
  --data "$(jq -nc --arg code "$DEMO_GRAPH_PRODUCT" \
    '{query:"mutation($code:String!){deleteProduct(code:$code)}",variables:{code:$code}}')"
demo_request GET "$DEMO_PRODUCT_URL/products/$DEMO_GRAPH_PRODUCT" 404
demo_request DELETE "$DEMO_INVENTORY_URL/inventory/$DEMO_GRAPH_PRODUCT" 204

# ЛАБОРАТОРНАЯ 5: Docker, Compose, сохранность данных и Kubernetes.
# Проверить конфигурацию и показать образы и десять контейнеров системы.
docker compose config --quiet
docker compose images
docker compose ps

# Создать проект, который должен пережить остановку всего Compose-стенда.
demo_request POST "$DEMO_MANAGEMENT_URL/projects" 201 \
  --data '{"order_name":"Проверка сохранности данных","start_date":"08-12-2026"}'
DEMO_PERSISTENT_ID=$(printf '%s' "$DEMO_RESPONSE" | jq -er '.id')

# Остановить стенд без удаления томов. Опцию -v не использовать.
docker compose down
docker compose up -d --wait --wait-timeout 300

# Ожидается HTTP 200 и прежнее название: проект сохранился в томе PostgreSQL.
demo_request GET "$DEMO_MANAGEMENT_URL/projects/$DEMO_PERSISTENT_ID" 200
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.order_name == "Проверка сохранности данных"'
demo_request DELETE "$DEMO_MANAGEMENT_URL/projects/$DEMO_PERSISTENT_ID" 204

# При желании показать общие модульные и сквозные проверки перед переходом к Kubernetes.
# Python 3 используется только готовыми скриптами проекта.
command -v python3 >/dev/null 2>&1 || brew install python
go test -race ./...
go vet ./...
python3 scripts/smoke.py
python3 scripts/recovery.py

# Подготовить локальный Kubernetes в kind; Docker Desktop остаётся запущенным.
# Используется отдельный кластер с уникальным именем, а не случайный текущий контекст kubectl.
command -v kind >/dev/null 2>&1 || brew install kind
command -v kubectl >/dev/null 2>&1 || brew install kubectl
DEMO_CLUSTER="mai-demo-$DEMO_RUN"
DEMO_KUBE_CONTEXT="kind-$DEMO_CLUSTER"

# Освободить ресурсы и HTTP-порты перед запуском второго стенда; тома Compose сохраняются.
docker compose down
kind create cluster --name "$DEMO_CLUSTER" --wait 180s

# Собранный ранее образ загрузить в узлы kind: Docker Desktop и Kubernetes имеют разные хранилища образов.
kind load docker-image mai-compsystems:local --name "$DEMO_CLUSTER"

# Применить настройки, инфраструктуру с PVC, затем приложения.
kubectl --context "$DEMO_KUBE_CONTEXT" apply -f deploy/k8s/00-config.yaml
kubectl --context "$DEMO_KUBE_CONTEXT" apply -f deploy/k8s/10-infrastructure.yaml
kubectl --context "$DEMO_KUBE_CONTEXT" apply -f deploy/k8s/20-applications.yaml

# Дождаться готовности; первый запуск инфраструктуры может занять несколько минут.
kubectl --context "$DEMO_KUBE_CONTEXT" -n mai-compsystems \
  wait --for=condition=Available deployment --all --timeout=600s
kubectl --context "$DEMO_KUBE_CONTEXT" -n mai-compsystems get deployments,pods,services,pvc

# Пробросить Management на порт 8081 Mac в фоне и сохранить PID только этого процесса.
DEMO_FORWARD_LOG=$(mktemp "${TMPDIR:-/tmp}/mai-forward.XXXXXX")
kubectl --context "$DEMO_KUBE_CONTEXT" -n mai-compsystems \
  port-forward service/management 8081:8080 >"$DEMO_FORWARD_LOG" 2>&1 &
DEMO_FORWARD_PID=$!
demo_wait_ready "$DEMO_MANAGEMENT_URL"
demo_request GET "$DEMO_MANAGEMENT_URL/readyz" 200

# Создать проект уже в Kubernetes, а не в остановленном Compose-стенде.
demo_request POST "$DEMO_MANAGEMENT_URL/projects" 201 \
  --data '{"order_name":"Расчёт в Kubernetes","start_date":"08-12-2026"}'
DEMO_KUBE_PROJECT_ID=$(printf '%s' "$DEMO_RESPONSE" | jq -er '.id')
DEMO_KUBE_PROJECT_URL="$DEMO_MANAGEMENT_URL/projects/$DEMO_KUBE_PROJECT_ID"
demo_request POST "$DEMO_KUBE_PROJECT_URL/works" 201 \
  --data '{"task":"Работа в Kubernetes","duration":2,"resource":10}'

# Management внутри кластера обращается к Calculator по Kubernetes Service.
# Ожидается duration=2 и iterations=1000000.
demo_request POST "$DEMO_KUBE_PROJECT_URL/calculate" 200 \
  --data '{"workers":2,"seed":42}'
printf '%s\n' "$DEMO_RESPONSE" | jq -e '.duration == 2 and .iterations == 1000000'
demo_request DELETE "$DEMO_KUBE_PROJECT_URL" 204

# При ошибке готовности или запроса посмотреть состояние, события и логи нужного сервиса.
# Эти команды не изменяют кластер.
kubectl --context "$DEMO_KUBE_CONTEXT" -n mai-compsystems get pods
kubectl --context "$DEMO_KUBE_CONTEXT" -n mai-compsystems \
  get events --sort-by=.metadata.creationTimestamp
kubectl --context "$DEMO_KUBE_CONTEXT" -n mai-compsystems \
  logs deployment/management --tail=30

# После завершения показа остановить проброс и удалить только созданный демонстрационный кластер.
# Вместе с кластером удаляются его демонстрационные данные; тома Compose остаются.
kill "$DEMO_FORWARD_PID"
wait "$DEMO_FORWARD_PID" 2>/dev/null || true
rm -f "$DEMO_FORWARD_LOG"
kind delete cluster --name "$DEMO_CLUSTER"

# Вернуть основной Compose-стенд в рабочее состояние.
docker compose up -d --wait --wait-timeout 300
docker compose ps
~~~
