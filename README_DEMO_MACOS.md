# Показ лабораторных на macOS

## Подготовка терминала

Откройте Docker Desktop и дождитесь запуска. Для команд ниже нужны Homebrew, `jq` и Go. Если `jq` или Go ещё не установлены, выполните соответствующую команду.

~~~zsh
command -v jq >/dev/null 2>&1 || brew install jq
command -v go >/dev/null 2>&1 || brew install go
~~~

В новом окне или вкладке терминала сначала выполните этот блок. Если репозиторий лежит в другом месте, поправьте путь в первой строке.

~~~zsh
cd "$HOME/progs/MAI_CompSystems" &&
  source ./scripts/demo-macos.sh &&
  command -v docker-credential-desktop &&
  docker info --format '{{.ServerVersion}}' &&
  docker compose version
~~~

`source` загружает `demo_request` и адреса сервисов в текущий терминал. Выполняйте задания по порядку в одной вкладке, чтобы между шагами сохранялись переменные с ответами и ID. При ошибке остановитесь и проверьте вывод, прежде чем продолжать.

## 1. Management, работы и расчёт

~~~zsh
# Собрать образ и запустить только необходимые сервисы, включая PostgreSQL.
docker compose up -d --build --wait --wait-timeout 300 management calculator &&
  docker compose ps management calculator postgres &&
  demo_request GET "$DEMO_MANAGEMENT_URL/readyz" 200 &&
  demo_request GET "$DEMO_CALCULATOR_URL/readyz" 200
~~~

### Создать проект

~~~zsh
# Создать проект с полями из задания. Ожидается HTTP 201 и пустой массив works.
demo_request POST "$DEMO_MANAGEMENT_URL/projects" 201 --data '{"order_name":"Изготовить изделие","start_date":"01-01-2022"}' &&
  DEMO_PROJECT_ID=$(printf '%s' "$DEMO_RESPONSE" | jq -er '.id') &&
  DEMO_PROJECT_URL="$DEMO_MANAGEMENT_URL/projects/$DEMO_PROJECT_ID"
~~~

### Добавить работы и показать расчёт

~~~zsh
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
~~~

## 2. REST API товаров, склада, заказов и уведомлений

### Запустить сервисы и добавить товар на склад

~~~zsh
docker compose up -d --wait --wait-timeout 300 && docker compose ps

DEMO_PRODUCT_CODE="product-$DEMO_RUN"
DEMO_ORDER_LAB2="order2-$DEMO_RUN"
DEMO_DATE=$(date '+%Y-%m-%d')

demo_request POST "$DEMO_PRODUCT_URL/products" 201 \
  --data "$(jq -nc --arg code "$DEMO_PRODUCT_CODE" \
    '{code:$code,name:"Прибор",weight:1.5,description:"Демонстрационный товар"}')"
demo_request POST "$DEMO_INVENTORY_URL/inventory" 201 \
  --data "$(jq -nc --arg code "$DEMO_PRODUCT_CODE" \
    '{code:$code,name:"Прибор",quantity:10,cost:"125.50"}')"
~~~

### Создать заказ и уведомление

~~~zsh
demo_request POST "$DEMO_ORDER_URL/orders" 201 \
  --data "$(jq -nc --arg code "$DEMO_ORDER_LAB2" --arg product "$DEMO_PRODUCT_CODE" --arg date "$DEMO_DATE" \
    '{code:$code,date:$date,items:[{product_code:$product,quantity:2}]}')"

demo_request POST "$DEMO_NOTIFICATION_URL/notifications" 201 \
  --data "$(jq -nc --arg id "manual-$DEMO_RUN" --arg date "$(date -u '+%Y-%m-%dT%H:%M:%SZ')" \
    '{id:$id,date:$date,type:"manual.demo",description:"Уведомление из REST API"}')"

# Отмена возвращает две единицы на склад. Для следующей работы остаток снова 10.
demo_request DELETE "$DEMO_ORDER_URL/orders/$DEMO_ORDER_LAB2" 204
~~~

## 3. REST и RabbitMQ

Используем тот же товар. Заказ на три единицы показывает оба взаимодействия: остаток уменьшается с 10 до 7, а в Notification появляется событие `order.created` для этого заказа.

~~~zsh
DEMO_ORDER_LAB3="order3-$DEMO_RUN"
demo_request POST "$DEMO_ORDER_URL/orders" 201 \
  --data "$(jq -nc --arg code "$DEMO_ORDER_LAB3" --arg product "$DEMO_PRODUCT_CODE" --arg date "$DEMO_DATE" \
    '{code:$code,date:$date,items:[{product_code:$product,quantity:3}]}')"
demo_request GET "$DEMO_INVENTORY_URL/inventory/$DEMO_PRODUCT_CODE" 200
demo_wait_notification "$DEMO_ORDER_LAB3"
~~~

## 4. GraphQL

Создаём заказ на тот же товар мутацией. Затем одним запросом получаем заказ из Order и название с весом товара из Product.

~~~zsh
DEMO_GRAPH_ORDER="graphql-order-$DEMO_RUN"

demo_request POST "$DEMO_GRAPHQL_URL" 200 \
  --data "$(jq -nc --arg code "$DEMO_GRAPH_ORDER" --arg product "$DEMO_PRODUCT_CODE" --arg date "$DEMO_DATE" \
    '{query:"mutation($input:OrderInput!){createOrder(input:$input){code status}}",variables:{input:{code:$code,date:$date,items:[{product_code:$product,quantity:2}]}}}')"

demo_request POST "$DEMO_GRAPHQL_URL" 200 \
  --data "$(jq -nc --arg code "$DEMO_GRAPH_ORDER" \
    '{query:"query($code:String!){order(code:$code){code status items{quantity cost product{code name weight}}}}",variables:{code:$code}}')"
~~~

## 5. Docker Compose и Kubernetes

### Показать сохранность данных в Compose

Создаём отдельный проект для проверки. После пересоздания контейнеров запрос должен вернуть проект с тем же ID и названием.

~~~zsh
# Создать проект с полями из задания. Ожидается HTTP 201 и пустой массив works.
demo_request POST "$DEMO_MANAGEMENT_URL/projects" 201 --data '{"order_name":"Изготовить изделие","start_date":"01-01-2022"}' &&
  DEMO_PROJECT_ID=$(printf '%s' "$DEMO_RESPONSE" | jq -er '.id') &&
  DEMO_PROJECT_URL="$DEMO_MANAGEMENT_URL/projects/$DEMO_PROJECT_ID"


docker compose ps
demo_request POST "$DEMO_MANAGEMENT_URL/projects" 201 \
  --data '{"order_name":"Проверка сохранности данных","start_date":"08-12-2026"}' &&
  DEMO_PERSISTENT_ID=$(printf '%s' "$DEMO_RESPONSE" | jq -er '.id') &&
  docker compose down &&
  docker compose up -d --wait --wait-timeout 300 &&
  demo_request GET "$DEMO_MANAGEMENT_URL/projects/$DEMO_PERSISTENT_ID" 200
~~~

### Запустить стенд в Kubernetes

~~~zsh
command -v kind >/dev/null 2>&1 || brew install kind
command -v kubectl >/dev/null 2>&1 || brew install kubectl
DEMO_CLUSTER="mai-demo-$DEMO_RUN"

# Останавливаем Compose, чтобы освободить ресурсы и порт Management.
docker compose stop &&
  kind create cluster --name "$DEMO_CLUSTER" --wait 180s &&
  kind load docker-image mai-compsystems:local --name "$DEMO_CLUSTER" &&
  kubectl --context "kind-$DEMO_CLUSTER" apply -f deploy/k8s/00-config.yaml &&
  kubectl --context "kind-$DEMO_CLUSTER" apply -f deploy/k8s/10-infrastructure.yaml -f deploy/k8s/20-applications.yaml &&
  kubectl --context "kind-$DEMO_CLUSTER" -n mai-compsystems \
    wait --for=condition=Available deployment --all --timeout=600s
~~~

Показываем запущенные сервисы и тома, затем проверяем Management через проброс порта.

~~~zsh
kubectl --context "kind-$DEMO_CLUSTER" -n mai-compsystems get pods,services,pvc
kubectl --context "kind-$DEMO_CLUSTER" -n mai-compsystems \
  port-forward service/management 8081:8080 &
DEMO_FORWARD_PID=$!
demo_wait_ready "$DEMO_MANAGEMENT_URL" &&
  demo_request GET "$DEMO_MANAGEMENT_URL/readyz" 200
~~~

### Вернуть стенд в Compose после показа

~~~zsh
kill "$DEMO_FORWARD_PID"
kind delete cluster --name "$DEMO_CLUSTER"
docker compose up -d --wait --wait-timeout 300
~~~
