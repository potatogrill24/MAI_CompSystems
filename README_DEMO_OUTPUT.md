## Лабораторная 1. Management и Calculator

~~~~text
Platform: Linux x86_64
macOS path replaced with /home/stepan/code/MAI_CompSystems.
jq, kind, kubectl installed temporarily for Linux; Homebrew not used.
/tmp/mai-demo-run/tools/jq
go version go1.26.8 linux/amd64
docker-credential-desktop: macOS-only prerequisite skipped on Linux.
29.8.0
Docker Compose version v5.5.1

Initial preparation: docker compose down (volumes retained).
 Container mai-compsystems-management-1 Stopping
 Container mai-compsystems-graphql-1 Stopping
 Container mai-compsystems-notification-1 Stopping
 Container mai-compsystems-notification-1 Stopped
 Container mai-compsystems-notification-1 Removing
 Container mai-compsystems-management-1 Stopped
 Container mai-compsystems-management-1 Removing
 Container mai-compsystems-graphql-1 Stopped
 Container mai-compsystems-graphql-1 Removing
 Container mai-compsystems-notification-1 Removed
 Container mai-compsystems-management-1 Removed
 Container mai-compsystems-calculator-1 Stopping
 Container mai-compsystems-graphql-1 Removed
 Container mai-compsystems-order-1 Stopping
 Container mai-compsystems-product-1 Stopping
 Container mai-compsystems-order-1 Stopped
 Container mai-compsystems-order-1 Removing
 Container mai-compsystems-product-1 Stopped
 Container mai-compsystems-product-1 Removing
 Container mai-compsystems-calculator-1 Stopped
 Container mai-compsystems-calculator-1 Removing
 Container mai-compsystems-order-1 Removed
 Container mai-compsystems-inventory-1 Stopping
 Container mai-compsystems-rabbitmq-1 Stopping
 Container mai-compsystems-mongo-1 Stopping
 Container mai-compsystems-mongo-1 Stopped
 Container mai-compsystems-mongo-1 Removing
 Container mai-compsystems-rabbitmq-1 Stopped
 Container mai-compsystems-rabbitmq-1 Removing
 Container mai-compsystems-product-1 Removed
 Container mai-compsystems-inventory-1 Stopped
 Container mai-compsystems-inventory-1 Removing
 Container mai-compsystems-calculator-1 Removed
 Container mai-compsystems-mongo-1 Removed
 Container mai-compsystems-rabbitmq-1 Removed
 Container mai-compsystems-inventory-1 Removed
 Container mai-compsystems-postgres-1 Stopping
 Container mai-compsystems-postgres-1 Stopped
 Container mai-compsystems-postgres-1 Removing
 Container mai-compsystems-postgres-1 Removed
 Network mai-compsystems_default Removing
 Network mai-compsystems_default Removed

README block 3
 Image mai-compsystems:local Building
#1 [internal] load local bake definitions
#1 reading from stdin 545B done
#1 DONE 0.0s

#2 [internal] load build definition from Dockerfile
#2 transferring dockerfile:
#2 transferring dockerfile: 381B 0.0s done
#2 DONE 0.4s

#3 [internal] load metadata for docker.io/library/alpine:3.23
#3 DONE 3.0s

#4 [internal] load metadata for docker.io/library/golang:1.26-alpine
#4 DONE 5.1s

#5 [internal] load .dockerignore
#5 transferring context:
#5 transferring context: 67B 0.1s done
#5 DONE 0.7s

#6 [internal] load build context
#6 DONE 0.0s

#7 [stage-1 1/3] FROM docker.io/library/alpine:3.23@sha256:469c9ea410b9215eaee7976ba6c0639039b444be8e5d638f7abbada189971eb2
#7 resolve docker.io/library/alpine:3.23@sha256:469c9ea410b9215eaee7976ba6c0639039b444be8e5d638f7abbada189971eb2
#7 resolve docker.io/library/alpine:3.23@sha256:469c9ea410b9215eaee7976ba6c0639039b444be8e5d638f7abbada189971eb2 1.4s done
#7 DONE 1.6s

#8 [build 1/6] FROM docker.io/library/golang:1.26-alpine@sha256:7092ef53ed1c692a612acc4547cd4f7779deff8936f5e12bd0da12e61fc06b95
#8 resolve docker.io/library/golang:1.26-alpine@sha256:7092ef53ed1c692a612acc4547cd4f7779deff8936f5e12bd0da12e61fc06b95 1.4s done
#8 ...

#6 [internal] load build context
#6 transferring context: 254.12kB 1.1s done
#6 DONE 2.7s

#8 [build 1/6] FROM docker.io/library/golang:1.26-alpine@sha256:7092ef53ed1c692a612acc4547cd4f7779deff8936f5e12bd0da12e61fc06b95
#8 DONE 7.8s

#8 [build 1/6] FROM docker.io/library/golang:1.26-alpine@sha256:7092ef53ed1c692a612acc4547cd4f7779deff8936f5e12bd0da12e61fc06b95
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 0B / 67.53MB 0.2s
#8 sha256:9e52f5702e5cce82a387f9f432f6bc1637f2ff8d8af8b2f11145b1f1ef4c373a 0B / 126B 0.2s
#8 sha256:a3d9582c694a4ac77411c5d6ef57fed792f33e17857d0a2fa4e1be151c6cbc9e 0B / 244.46kB 0.2s
#8 sha256:9e52f5702e5cce82a387f9f432f6bc1637f2ff8d8af8b2f11145b1f1ef4c373a 126B / 126B 0.8s
#8 sha256:9e52f5702e5cce82a387f9f432f6bc1637f2ff8d8af8b2f11145b1f1ef4c373a 126B / 126B 0.9s done
#8 sha256:916b0eb93fdee80c2fba4dbe91e5d1bec47c7d8424a3a15ad7f7526b3032a30b 0B / 3.87MB 0.2s
#8 sha256:a3d9582c694a4ac77411c5d6ef57fed792f33e17857d0a2fa4e1be151c6cbc9e 244.46kB / 244.46kB 2.0s
#8 sha256:a3d9582c694a4ac77411c5d6ef57fed792f33e17857d0a2fa4e1be151c6cbc9e 244.46kB / 244.46kB 2.1s done
#8 sha256:916b0eb93fdee80c2fba4dbe91e5d1bec47c7d8424a3a15ad7f7526b3032a30b 1.05MB / 3.87MB 3.9s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 4.19MB / 67.53MB 5.4s
#8 sha256:916b0eb93fdee80c2fba4dbe91e5d1bec47c7d8424a3a15ad7f7526b3032a30b 2.10MB / 3.87MB 5.1s
#8 sha256:916b0eb93fdee80c2fba4dbe91e5d1bec47c7d8424a3a15ad7f7526b3032a30b 3.15MB / 3.87MB 6.2s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 8.39MB / 67.53MB 7.7s
#8 sha256:916b0eb93fdee80c2fba4dbe91e5d1bec47c7d8424a3a15ad7f7526b3032a30b 3.87MB / 3.87MB 6.6s
#8 sha256:916b0eb93fdee80c2fba4dbe91e5d1bec47c7d8424a3a15ad7f7526b3032a30b 3.87MB / 3.87MB 6.8s done
#8 extracting sha256:916b0eb93fdee80c2fba4dbe91e5d1bec47c7d8424a3a15ad7f7526b3032a30b
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 12.58MB / 67.53MB 9.2s
#8 extracting sha256:916b0eb93fdee80c2fba4dbe91e5d1bec47c7d8424a3a15ad7f7526b3032a30b 0.8s done
#8 extracting sha256:a3d9582c694a4ac77411c5d6ef57fed792f33e17857d0a2fa4e1be151c6cbc9e
#8 extracting sha256:a3d9582c694a4ac77411c5d6ef57fed792f33e17857d0a2fa4e1be151c6cbc9e 0.8s done
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 16.78MB / 67.53MB 11.7s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 20.97MB / 67.53MB 12.9s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 25.17MB / 67.53MB 14.7s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 29.36MB / 67.53MB 16.7s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 33.55MB / 67.53MB 18.0s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 37.75MB / 67.53MB 20.4s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 41.94MB / 67.53MB 22.8s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 46.14MB / 67.53MB 24.3s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 50.33MB / 67.53MB 25.4s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 54.53MB / 67.53MB 26.6s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 58.72MB / 67.53MB 28.1s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 62.91MB / 67.53MB 29.9s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 67.11MB / 67.53MB 31.8s
#8 sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 67.53MB / 67.53MB 32.7s done
#8 DONE 41.0s

#8 [build 1/6] FROM docker.io/library/golang:1.26-alpine@sha256:7092ef53ed1c692a612acc4547cd4f7779deff8936f5e12bd0da12e61fc06b95
#8 extracting sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c
#8 extracting sha256:c47c3303b1366b81636a10ea5346d0373fdfc43f512a0221b170c41406674d1c 3.9s done
#8 DONE 44.9s

#8 [build 1/6] FROM docker.io/library/golang:1.26-alpine@sha256:7092ef53ed1c692a612acc4547cd4f7779deff8936f5e12bd0da12e61fc06b95
#8 extracting sha256:9e52f5702e5cce82a387f9f432f6bc1637f2ff8d8af8b2f11145b1f1ef4c373a
#8 extracting sha256:9e52f5702e5cce82a387f9f432f6bc1637f2ff8d8af8b2f11145b1f1ef4c373a 0.6s done
#8 DONE 45.6s

#8 [build 1/6] FROM docker.io/library/golang:1.26-alpine@sha256:7092ef53ed1c692a612acc4547cd4f7779deff8936f5e12bd0da12e61fc06b95
#8 extracting sha256:4f4fb700ef54461cfa02571ae0db9a0dc1e0cdb5577484a6d75e68dc38e8acc1
#8 extracting sha256:4f4fb700ef54461cfa02571ae0db9a0dc1e0cdb5577484a6d75e68dc38e8acc1 0.8s done
#8 DONE 46.4s

#9 [build 2/6] WORKDIR /src
#9 DONE 11.1s

#10 [build 3/6] COPY go.mod go.sum ./
#10 DONE 4.9s

#11 [build 4/6] RUN go mod download
#11 DONE 66.8s

#12 [build 5/6] COPY . .
#12 DONE 10.3s

#13 [build 6/6] RUN CGO_ENABLED=0 go build -trimpath -ldflags='-s -w' -o /server ./cmd/server
#13 DONE 50.5s

#14 [stage-1 2/3] RUN apk add --no-cache ca-certificates wget && adduser -D -u 10001 app
#14 CACHED

#15 [stage-1 3/3] COPY --from=build /server /usr/local/bin/server
#15 DONE 4.4s

#16 exporting to image
#16 exporting layers
#16 exporting layers 8.3s done
#16 exporting manifest sha256:17767aed83d7c660aa79987594d4e2ae93c0c580ab7efce7204e6554f08091d4
#16 exporting manifest sha256:17767aed83d7c660aa79987594d4e2ae93c0c580ab7efce7204e6554f08091d4 1.0s done
#16 exporting config sha256:831cc095908c72812007195542a69b95a812681e5551bf0c5826443b44a53548
#16 exporting config sha256:831cc095908c72812007195542a69b95a812681e5551bf0c5826443b44a53548 1.1s done
#16 exporting attestation manifest sha256:2e5e92a0dab4cff56c891e19b3f4622a0a110a44aba810683922685514cd237a
#16 exporting attestation manifest sha256:2e5e92a0dab4cff56c891e19b3f4622a0a110a44aba810683922685514cd237a 1.4s done
#16 exporting manifest list sha256:eb95092fc031ada86d01a724be2ac5e213622ac3b71e1403e6248b53e3684480
#16 exporting manifest list sha256:eb95092fc031ada86d01a724be2ac5e213622ac3b71e1403e6248b53e3684480 0.9s done
#16 naming to docker.io/library/mai-compsystems:local
#16 naming to docker.io/library/mai-compsystems:local 0.2s done
#16 unpacking to docker.io/library/mai-compsystems:local
#16 unpacking to docker.io/library/mai-compsystems:local 1.1s done
#16 DONE 15.3s

#17 resolving provenance for metadata file
#17 DONE 0.0s
 Image mai-compsystems:local Built
 Network mai-compsystems_default Creating
 Network mai-compsystems_default Creating
 Network mai-compsystems_default Created
 Network mai-compsystems_default Created
 Container mai-compsystems-postgres-1 Creating
 Container mai-compsystems-calculator-1 Creating
 Container mai-compsystems-calculator-1 Created
 Container mai-compsystems-postgres-1 Created
 Container mai-compsystems-management-1 Creating
 Container mai-compsystems-management-1 Created
 Container mai-compsystems-calculator-1 Starting
 Container mai-compsystems-postgres-1 Starting
 Container mai-compsystems-calculator-1 Started
 Container mai-compsystems-postgres-1 Started
 Container mai-compsystems-calculator-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-calculator-1 Healthy
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-management-1 Starting
 Container mai-compsystems-management-1 Started
 Container mai-compsystems-calculator-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-management-1 Waiting
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-calculator-1 Healthy
 Container mai-compsystems-management-1 Healthy
NAME                           IMAGE                   COMMAND                  SERVICE      CREATED          STATUS                    PORTS
mai-compsystems-calculator-1   mai-compsystems:local   "server"                 calculator   30 seconds ago   Up 16 seconds (healthy)   127.0.0.1:8082->8080/tcp
mai-compsystems-management-1   mai-compsystems:local   "server"                 management   21 seconds ago   Up 6 seconds (healthy)    127.0.0.1:8081->8080/tcp
mai-compsystems-postgres-1     postgres:17-alpine      "docker-entrypoint.s…"   postgres     30 seconds ago   Up 14 seconds (healthy)   5432/tcp

GET http://127.0.0.1:8081/readyz -> HTTP 200 (ожидается 200)
{
  "status": "ready"
}

GET http://127.0.0.1:8082/readyz -> HTTP 200 (ожидается 200)
{
  "status": "ready"
}
BLOCK 3: exit=0

README block 4

POST http://127.0.0.1:8081/projects -> HTTP 201 (ожидается 201)
{
  "id": 4,
  "order_name": "Изготовить изделие",
  "start_date": "01-01-2022",
  "works": []
}
BLOCK 4: exit=0

README block 5

PATCH http://127.0.0.1:8081/projects/4 -> HTTP 200 (ожидается 200)
{
  "id": 4,
  "order_name": "Изготовить опытный образец",
  "start_date": "02-01-2022",
  "works": []
}

POST http://127.0.0.1:8081/projects/4/works -> HTTP 201 (ожидается 201)
{
  "id": 1,
  "task": "Подготовить корпус",
  "duration": 2,
  "resource": 6,
  "pred": []
}

POST http://127.0.0.1:8081/projects/4/works -> HTTP 201 (ожидается 201)
{
  "id": 2,
  "task": "Подготовить электронику",
  "duration": 3,
  "resource": 4,
  "pred": []
}

POST http://127.0.0.1:8081/projects/4/works -> HTTP 201 (ожидается 201)
{
  "id": 3,
  "task": "Собрать изделие",
  "duration": 4,
  "resource": 10,
  "pred": []
}

PUT http://127.0.0.1:8081/projects/4/works/3/predecessors -> HTTP 200 (ожидается 200)
{
  "id": 3,
  "task": "Собрать изделие",
  "duration": 4,
  "resource": 10,
  "pred": [
    1,
    2
  ]
}

GET http://127.0.0.1:8081/projects/4 -> HTTP 200 (ожидается 200)
{
  "id": 4,
  "order_name": "Изготовить опытный образец",
  "start_date": "02-01-2022",
  "works": [
    {
      "id": 1,
      "task": "Подготовить корпус",
      "duration": 2,
      "resource": 6,
      "pred": []
    },
    {
      "id": 2,
      "task": "Подготовить электронику",
      "duration": 3,
      "resource": 4,
      "pred": []
    },
    {
      "id": 3,
      "task": "Собрать изделие",
      "duration": 4,
      "resource": 10,
      "pred": [
        1,
        2
      ]
    }
  ]
}
 id |         order_name         | work_count
----+----------------------------+------------
  4 | Изготовить опытный образец |          3
(1 row)


POST http://127.0.0.1:8081/projects/4/calculate -> HTTP 200 (ожидается 200)
{
  "duration": 7,
  "iterations": 1000000,
  "schedule": [
    {
      "finish": 3,
      "resource": 4,
      "start": 0,
      "work_id": 2
    },
    {
      "finish": 2,
      "resource": 6,
      "start": 0,
      "work_id": 1
    },
    {
      "finish": 7,
      "resource": 10,
      "start": 3,
      "work_id": 3
    }
  ],
  "seed": 42,
  "sequence": [
    2,
    1,
    3
  ],
  "workers": 2
}
true

POST http://127.0.0.1:8081/projects/4/calculate -> HTTP 200 (ожидается 200)
{
  "duration": 7,
  "iterations": 1000000,
  "schedule": [
    {
      "finish": 3,
      "resource": 4,
      "start": 0,
      "work_id": 2
    },
    {
      "finish": 2,
      "resource": 6,
      "start": 0,
      "work_id": 1
    },
    {
      "finish": 7,
      "resource": 10,
      "start": 3,
      "work_id": 3
    }
  ],
  "seed": 42,
  "sequence": [
    2,
    1,
    3
  ],
  "workers": 1
}
BLOCK 5: exit=0

LAB 1 COMPLETE
~~~~

## Лабораторная 2. REST API Product, Inventory, Order, Notification

~~~~text

README block 6
 Container mai-compsystems-management-1 Running
 Container mai-compsystems-calculator-1 Running
 Container mai-compsystems-postgres-1 Running
 Container mai-compsystems-mongo-1 Creating
 Container mai-compsystems-rabbitmq-1 Creating
 Container mai-compsystems-inventory-1 Creating
 Container mai-compsystems-product-1 Creating
 Container mai-compsystems-inventory-1 Created
 Container mai-compsystems-product-1 Created
 Container mai-compsystems-rabbitmq-1 Created
 Container mai-compsystems-mongo-1 Created
 Container mai-compsystems-notification-1 Creating
 Container mai-compsystems-order-1 Creating
 Container mai-compsystems-notification-1 Created
 Container mai-compsystems-order-1 Created
 Container mai-compsystems-graphql-1 Creating
 Container mai-compsystems-graphql-1 Created
 Container mai-compsystems-mongo-1 Starting
 Container mai-compsystems-rabbitmq-1 Starting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-calculator-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-product-1 Starting
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-inventory-1 Starting
 Container mai-compsystems-calculator-1 Healthy
 Container mai-compsystems-mongo-1 Started
 Container mai-compsystems-rabbitmq-1 Started
 Container mai-compsystems-mongo-1 Waiting
 Container mai-compsystems-rabbitmq-1 Waiting
 Container mai-compsystems-product-1 Started
 Container mai-compsystems-inventory-1 Started
 Container mai-compsystems-inventory-1 Waiting
 Container mai-compsystems-rabbitmq-1 Waiting
 Container mai-compsystems-mongo-1 Waiting
 Container mai-compsystems-inventory-1 Healthy
 Container mai-compsystems-mongo-1 Healthy
 Container mai-compsystems-mongo-1 Healthy
 Container mai-compsystems-rabbitmq-1 Healthy
 Container mai-compsystems-notification-1 Starting
 Container mai-compsystems-rabbitmq-1 Healthy
 Container mai-compsystems-order-1 Starting
 Container mai-compsystems-notification-1 Started
 Container mai-compsystems-order-1 Started
 Container mai-compsystems-product-1 Waiting
 Container mai-compsystems-order-1 Waiting
 Container mai-compsystems-product-1 Healthy
 Container mai-compsystems-order-1 Healthy
 Container mai-compsystems-graphql-1 Starting
 Container mai-compsystems-graphql-1 Started
 Container mai-compsystems-inventory-1 Waiting
 Container mai-compsystems-mongo-1 Waiting
 Container mai-compsystems-order-1 Waiting
 Container mai-compsystems-notification-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-rabbitmq-1 Waiting
 Container mai-compsystems-calculator-1 Waiting
 Container mai-compsystems-product-1 Waiting
 Container mai-compsystems-management-1 Waiting
 Container mai-compsystems-graphql-1 Waiting
 Container mai-compsystems-notification-1 Healthy
 Container mai-compsystems-rabbitmq-1 Healthy
 Container mai-compsystems-calculator-1 Healthy
 Container mai-compsystems-management-1 Healthy
 Container mai-compsystems-order-1 Healthy
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-mongo-1 Healthy
 Container mai-compsystems-product-1 Healthy
 Container mai-compsystems-inventory-1 Healthy
 Container mai-compsystems-graphql-1 Healthy
NAME                             IMAGE                   COMMAND                  SERVICE        CREATED              STATUS                        PORTS
mai-compsystems-calculator-1     mai-compsystems:local   "server"                 calculator     About a minute ago   Up About a minute (healthy)   127.0.0.1:8082->8080/tcp
mai-compsystems-graphql-1        mai-compsystems:local   "server"                 graphql        47 seconds ago       Up 7 seconds (healthy)        127.0.0.1:8080->8080/tcp
mai-compsystems-inventory-1      mai-compsystems:local   "server"                 inventory      57 seconds ago       Up 35 seconds (healthy)       127.0.0.1:8084->8080/tcp
mai-compsystems-management-1     mai-compsystems:local   "server"                 management     About a minute ago   Up About a minute (healthy)   127.0.0.1:8081->8080/tcp
mai-compsystems-mongo-1          mongo:8.0               "docker-entrypoint.s…"   mongo          57 seconds ago       Up 44 seconds (healthy)       27017/tcp
mai-compsystems-notification-1   mai-compsystems:local   "server"                 notification   50 seconds ago       Up 18 seconds (healthy)       127.0.0.1:8086->8080/tcp
mai-compsystems-order-1          mai-compsystems:local   "server"                 order          50 seconds ago       Up 16 seconds (healthy)       127.0.0.1:8085->8080/tcp
mai-compsystems-postgres-1       postgres:17-alpine      "docker-entrypoint.s…"   postgres       About a minute ago   Up About a minute (healthy)   5432/tcp
mai-compsystems-product-1        mai-compsystems:local   "server"                 product        57 seconds ago       Up 39 seconds (healthy)       127.0.0.1:8083->8080/tcp
mai-compsystems-rabbitmq-1       rabbitmq:4.1-alpine     "docker-entrypoint.s…"   rabbitmq       57 seconds ago       Up 42 seconds (healthy)       4369/tcp, 5671-5672/tcp, 15691-15692/tcp, 25672/tcp

POST http://127.0.0.1:8083/products -> HTTP 201 (ожидается 201)
{
  "code": "product-e003796f",
  "name": "Прибор",
  "weight": 1.5,
  "description": "Демонстрационный товар"
}

POST http://127.0.0.1:8084/inventory -> HTTP 201 (ожидается 201)
{
  "code": "product-e003796f",
  "name": "Прибор",
  "quantity": 10,
  "cost": "125.50"
}
BLOCK 6: exit=0

README block 7

POST http://127.0.0.1:8085/orders -> HTTP 201 (ожидается 201)
{
  "code": "order2-e003796f",
  "date": "2026-12-09",
  "items": [
    {
      "product_code": "product-e003796f",
      "name": "Прибор",
      "quantity": 2,
      "cost": "125.50"
    }
  ],
  "status": "confirmed"
}

POST http://127.0.0.1:8086/notifications -> HTTP 201 (ожидается 201)
{
  "id": "manual-e003796f",
  "type": "manual.demo",
  "description": "Уведомление из REST API",
  "date": "2026-12-09T12:31:52Z"
}

DELETE http://127.0.0.1:8085/orders/order2-e003796f -> HTTP 204 (ожидается 204)
BLOCK 7: exit=0

LAB 2 COMPLETE
~~~~

## Лабораторная 3. REST и RabbitMQ

~~~~text

README block 8

POST http://127.0.0.1:8085/orders -> HTTP 201 (ожидается 201)
{
  "code": "order3-e003796f",
  "date": "2026-12-09",
  "items": [
    {
      "product_code": "product-e003796f",
      "name": "Прибор",
      "quantity": 3,
      "cost": "125.50"
    }
  ],
  "status": "confirmed"
}

GET http://127.0.0.1:8084/inventory/product-e003796f -> HTTP 200 (ожидается 200)
{
  "code": "product-e003796f",
  "name": "Прибор",
  "quantity": 7,
  "cost": "125.50"
}
{
  "id": "order3-e003796f:created",
  "type": "order.created",
  "description": "Order order3-e003796f confirmed",
  "date": "2026-12-09T12:31:58.239Z"
}
BLOCK 8: exit=0

LAB 3 COMPLETE
~~~~

## Лабораторная 4. GraphQL

~~~~text

README block 9

POST http://127.0.0.1:8080/graphql -> HTTP 200 (ожидается 200)
{
  "data": {
    "createOrder": {
      "code": "graphql-order-e003796f",
      "status": "confirmed"
    }
  }
}

POST http://127.0.0.1:8080/graphql -> HTTP 200 (ожидается 200)
{
  "data": {
    "order": {
      "code": "graphql-order-e003796f",
      "items": [
        {
          "cost": "125.50",
          "product": {
            "code": "product-e003796f",
            "name": "Прибор",
            "weight": 1.5
          },
          "quantity": 2
        }
      ],
      "status": "confirmed"
    }
  }
}
BLOCK 9: exit=0

LAB 4 COMPLETE
~~~~

## Лабораторная 5. Docker Compose и Kubernetes

~~~~text

README block 10

POST http://127.0.0.1:8081/projects -> HTTP 201 (ожидается 201)
{
  "id": 5,
  "order_name": "Изготовить изделие",
  "start_date": "01-01-2022",
  "works": []
}
NAME                             IMAGE                   COMMAND                  SERVICE        CREATED              STATUS                        PORTS
mai-compsystems-calculator-1     mai-compsystems:local   "server"                 calculator     About a minute ago   Up About a minute (healthy)   127.0.0.1:8082->8080/tcp
mai-compsystems-graphql-1        mai-compsystems:local   "server"                 graphql        54 seconds ago       Up 15 seconds (healthy)       127.0.0.1:8080->8080/tcp
mai-compsystems-inventory-1      mai-compsystems:local   "server"                 inventory      About a minute ago   Up 43 seconds (healthy)       127.0.0.1:8084->8080/tcp
mai-compsystems-management-1     mai-compsystems:local   "server"                 management     About a minute ago   Up About a minute (healthy)   127.0.0.1:8081->8080/tcp
mai-compsystems-mongo-1          mongo:8.0               "docker-entrypoint.s…"   mongo          About a minute ago   Up 51 seconds (healthy)       27017/tcp
mai-compsystems-notification-1   mai-compsystems:local   "server"                 notification   57 seconds ago       Up 26 seconds (healthy)       127.0.0.1:8086->8080/tcp
mai-compsystems-order-1          mai-compsystems:local   "server"                 order          57 seconds ago       Up 23 seconds (healthy)       127.0.0.1:8085->8080/tcp
mai-compsystems-postgres-1       postgres:17-alpine      "docker-entrypoint.s…"   postgres       About a minute ago   Up About a minute (healthy)   5432/tcp
mai-compsystems-product-1        mai-compsystems:local   "server"                 product        About a minute ago   Up 47 seconds (healthy)       127.0.0.1:8083->8080/tcp
mai-compsystems-rabbitmq-1       rabbitmq:4.1-alpine     "docker-entrypoint.s…"   rabbitmq       About a minute ago   Up 50 seconds (healthy)       4369/tcp, 5671-5672/tcp, 15691-15692/tcp, 25672/tcp

POST http://127.0.0.1:8081/projects -> HTTP 201 (ожидается 201)
{
  "id": 6,
  "order_name": "Проверка сохранности данных",
  "start_date": "08-12-2026",
  "works": []
}
 Container mai-compsystems-graphql-1 Stopping
 Container mai-compsystems-management-1 Stopping
 Container mai-compsystems-notification-1 Stopping
 Container mai-compsystems-graphql-1 Stopped
 Container mai-compsystems-graphql-1 Removing
 Container mai-compsystems-management-1 Stopped
 Container mai-compsystems-management-1 Removing
 Container mai-compsystems-notification-1 Stopped
 Container mai-compsystems-notification-1 Removing
 Container mai-compsystems-graphql-1 Removed
 Container mai-compsystems-product-1 Stopping
 Container mai-compsystems-order-1 Stopping
 Container mai-compsystems-management-1 Removed
 Container mai-compsystems-calculator-1 Stopping
 Container mai-compsystems-notification-1 Removed
 Container mai-compsystems-order-1 Stopped
 Container mai-compsystems-order-1 Removing
 Container mai-compsystems-product-1 Stopped
 Container mai-compsystems-product-1 Removing
 Container mai-compsystems-order-1 Removed
 Container mai-compsystems-rabbitmq-1 Stopping
 Container mai-compsystems-mongo-1 Stopping
 Container mai-compsystems-inventory-1 Stopping
 Container mai-compsystems-calculator-1 Stopped
 Container mai-compsystems-calculator-1 Removing
 Container mai-compsystems-product-1 Removed
 Container mai-compsystems-calculator-1 Removed
 Container mai-compsystems-inventory-1 Stopped
 Container mai-compsystems-inventory-1 Removing
 Container mai-compsystems-inventory-1 Removed
 Container mai-compsystems-postgres-1 Stopping
 Container mai-compsystems-rabbitmq-1 Stopped
 Container mai-compsystems-rabbitmq-1 Removing
 Container mai-compsystems-rabbitmq-1 Removed
 Container mai-compsystems-mongo-1 Stopped
 Container mai-compsystems-mongo-1 Removing
 Container mai-compsystems-mongo-1 Removed
 Container mai-compsystems-postgres-1 Stopped
 Container mai-compsystems-postgres-1 Removing
 Container mai-compsystems-postgres-1 Removed
 Network mai-compsystems_default Removing
 Network mai-compsystems_default Removed
 Network mai-compsystems_default Creating
 Network mai-compsystems_default Creating
 Network mai-compsystems_default Created
 Network mai-compsystems_default Created
 Container mai-compsystems-calculator-1 Creating
 Container mai-compsystems-rabbitmq-1 Creating
 Container mai-compsystems-mongo-1 Creating
 Container mai-compsystems-postgres-1 Creating
 Container mai-compsystems-calculator-1 Created
 Container mai-compsystems-postgres-1 Created
 Container mai-compsystems-product-1 Creating
 Container mai-compsystems-management-1 Creating
 Container mai-compsystems-inventory-1 Creating
 Container mai-compsystems-mongo-1 Created
 Container mai-compsystems-rabbitmq-1 Created
 Container mai-compsystems-notification-1 Creating
 Container mai-compsystems-product-1 Created
 Container mai-compsystems-management-1 Created
 Container mai-compsystems-inventory-1 Created
 Container mai-compsystems-order-1 Creating
 Container mai-compsystems-notification-1 Created
 Container mai-compsystems-order-1 Created
 Container mai-compsystems-graphql-1 Creating
 Container mai-compsystems-graphql-1 Created
 Container mai-compsystems-calculator-1 Starting
 Container mai-compsystems-mongo-1 Starting
 Container mai-compsystems-postgres-1 Starting
 Container mai-compsystems-rabbitmq-1 Starting
 Container mai-compsystems-calculator-1 Started
 Container mai-compsystems-mongo-1 Started
 Container mai-compsystems-postgres-1 Started
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-calculator-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-calculator-1 Healthy
 Container mai-compsystems-rabbitmq-1 Started
 Container mai-compsystems-rabbitmq-1 Waiting
 Container mai-compsystems-mongo-1 Waiting
 Container mai-compsystems-mongo-1 Healthy
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-product-1 Starting
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-management-1 Starting
 Container mai-compsystems-inventory-1 Starting
 Container mai-compsystems-rabbitmq-1 Healthy
 Container mai-compsystems-notification-1 Starting
 Container mai-compsystems-product-1 Started
 Container mai-compsystems-management-1 Started
 Container mai-compsystems-inventory-1 Started
 Container mai-compsystems-inventory-1 Waiting
 Container mai-compsystems-rabbitmq-1 Waiting
 Container mai-compsystems-mongo-1 Waiting
 Container mai-compsystems-rabbitmq-1 Healthy
 Container mai-compsystems-mongo-1 Healthy
 Container mai-compsystems-notification-1 Started
 Container mai-compsystems-inventory-1 Healthy
 Container mai-compsystems-order-1 Starting
 Container mai-compsystems-order-1 Started
 Container mai-compsystems-product-1 Waiting
 Container mai-compsystems-order-1 Waiting
 Container mai-compsystems-product-1 Healthy
 Container mai-compsystems-order-1 Healthy
 Container mai-compsystems-graphql-1 Starting
 Container mai-compsystems-graphql-1 Started
 Container mai-compsystems-rabbitmq-1 Waiting
 Container mai-compsystems-calculator-1 Waiting
 Container mai-compsystems-graphql-1 Waiting
 Container mai-compsystems-mongo-1 Waiting
 Container mai-compsystems-order-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-inventory-1 Waiting
 Container mai-compsystems-product-1 Waiting
 Container mai-compsystems-management-1 Waiting
 Container mai-compsystems-notification-1 Waiting
 Container mai-compsystems-notification-1 Healthy
 Container mai-compsystems-order-1 Healthy
 Container mai-compsystems-mongo-1 Healthy
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-product-1 Healthy
 Container mai-compsystems-management-1 Healthy
 Container mai-compsystems-inventory-1 Healthy
 Container mai-compsystems-calculator-1 Healthy
 Container mai-compsystems-rabbitmq-1 Healthy
 Container mai-compsystems-graphql-1 Healthy

GET http://127.0.0.1:8081/projects/6 -> HTTP 200 (ожидается 200)
{
  "id": 6,
  "order_name": "Проверка сохранности данных",
  "start_date": "08-12-2026",
  "works": []
}
BLOCK 10: exit=0

README block 11
 Container mai-compsystems-graphql-1 Stopping
 Container mai-compsystems-management-1 Stopping
 Container mai-compsystems-notification-1 Stopping
 Container mai-compsystems-graphql-1 Stopped
 Container mai-compsystems-order-1 Stopping
 Container mai-compsystems-product-1 Stopping
 Container mai-compsystems-management-1 Stopped
 Container mai-compsystems-calculator-1 Stopping
 Container mai-compsystems-notification-1 Stopped
 Container mai-compsystems-product-1 Stopped
 Container mai-compsystems-order-1 Stopped
 Container mai-compsystems-rabbitmq-1 Stopping
 Container mai-compsystems-mongo-1 Stopping
 Container mai-compsystems-inventory-1 Stopping
 Container mai-compsystems-calculator-1 Stopped
 Container mai-compsystems-inventory-1 Stopped
 Container mai-compsystems-postgres-1 Stopping
 Container mai-compsystems-mongo-1 Stopped
 Container mai-compsystems-rabbitmq-1 Stopped
 Container mai-compsystems-postgres-1 Stopped
Creating cluster "mai-demo-e003796f" ...
 • Ensuring node image (kindest/node:v1.34.0) 🖼  ...
 ✓ Ensuring node image (kindest/node:v1.34.0) 🖼
 • Preparing nodes 📦   ...
 ✓ Preparing nodes 📦
 • Writing configuration 📜  ...
 ✓ Writing configuration 📜
 • Starting control-plane 🕹️  ...
 ✓ Starting control-plane 🕹️
 • Installing CNI 🔌  ...
 ✓ Installing CNI 🔌
 • Installing StorageClass 💾  ...
 ✓ Installing StorageClass 💾
 • Waiting ≤ 3m0s for control-plane = Ready ⏳  ...
 ✓ Waiting ≤ 3m0s for control-plane = Ready ⏳
 • Ready after 50s 💚
Set kubectl context to "kind-mai-demo-e003796f"
You can now use your cluster with:

kubectl cluster-info --context kind-mai-demo-e003796f

Have a question, bug, or feature request? Let us know! https://kind.sigs.k8s.io/#community 🙂
Image: "mai-compsystems:local" with ID "sha256:eb95092fc031ada86d01a724be2ac5e213622ac3b71e1403e6248b53e3684480" not yet present on node "mai-demo-e003796f-control-plane", loading...
namespace/mai-compsystems created
configmap/app-config created
secret/app-secrets created
persistentvolumeclaim/postgres-data created
deployment.apps/postgres created
service/postgres created
persistentvolumeclaim/mongo-data created
deployment.apps/mongo created
service/mongo created
persistentvolumeclaim/rabbitmq-data created
deployment.apps/rabbitmq created
service/rabbitmq created
deployment.apps/management created
service/management created
deployment.apps/calculator created
service/calculator created
deployment.apps/product created
service/product created
deployment.apps/inventory created
service/inventory created
deployment.apps/order created
service/order created
deployment.apps/notification created
service/notification created
deployment.apps/graphql created
service/graphql created
deployment.apps/calculator condition met
deployment.apps/graphql condition met
deployment.apps/inventory condition met
deployment.apps/management condition met
deployment.apps/mongo condition met
deployment.apps/notification condition met
deployment.apps/order condition met
deployment.apps/postgres condition met
deployment.apps/product condition met
deployment.apps/rabbitmq condition met
BLOCK 11: exit=0

README block 12
NAME                                READY   STATUS    RESTARTS        AGE
pod/calculator-cbdddfb88-9rvxz      1/1     Running   0               7m45s
pod/graphql-787b9fdd99-rf24m        1/1     Running   0               7m19s
pod/inventory-56ff7cb64b-vrkhk      1/1     Running   5 (5m4s ago)    7m28s
pod/management-6d7748f98f-gzw59     1/1     Running   5 (5m29s ago)   7m48s
pod/mongo-59c4d64889-rd5j6          1/1     Running   0               7m55s
pod/notification-577fd8b44f-prnzc   1/1     Running   6 (3m23s ago)   7m23s
pod/order-d67f6d8b-qgwz9            1/1     Running   6 (3m16s ago)   7m26s
pod/postgres-7f6fc4875b-8fv26       1/1     Running   0               7m59s
pod/product-d58cfdd9c-p8mzl         1/1     Running   5 (5m26s ago)   7m33s
pod/rabbitmq-5dbfb7c6db-c5nql       1/1     Running   0               7m51s

NAME                   TYPE        CLUSTER-IP      EXTERNAL-IP   PORT(S)     AGE
service/calculator     ClusterIP   10.96.239.206   <none>        8080/TCP    7m44s
service/graphql        ClusterIP   10.96.99.128    <none>        8080/TCP    7m18s
service/inventory      ClusterIP   10.96.173.111   <none>        8080/TCP    7m28s
service/management     ClusterIP   10.96.135.171   <none>        8080/TCP    7m47s
service/mongo          ClusterIP   10.96.44.65     <none>        27017/TCP   7m55s
service/notification   ClusterIP   10.96.161.98    <none>        8080/TCP    7m22s
service/order          ClusterIP   10.96.32.19     <none>        8080/TCP    7m26s
service/postgres       ClusterIP   10.96.245.169   <none>        5432/TCP    7m59s
service/product        ClusterIP   10.96.18.142    <none>        8080/TCP    7m33s
service/rabbitmq       ClusterIP   10.96.222.187   <none>        5672/TCP    7m51s

NAME                                  STATUS   VOLUME                                     CAPACITY   ACCESS MODES   STORAGECLASS   VOLUMEATTRIBUTESCLASS   AGE
persistentvolumeclaim/mongo-data      Bound    pvc-061ceec9-1464-4930-a927-f06ca4c982e1   2Gi        RWO            standard       <unset>                 7m58s
persistentvolumeclaim/postgres-data   Bound    pvc-6cb4bec4-8a10-44c5-990b-5ce7a7f6a025   2Gi        RWO            standard       <unset>                 8m
persistentvolumeclaim/rabbitmq-data   Bound    pvc-b3645f6f-fd0a-4be9-90ee-680bbcdf73e3   2Gi        RWO            standard       <unset>                 7m53s
Forwarding from 127.0.0.1:8081 -> 8080
Forwarding from [::1]:8081 -> 8080
Handling connection for 8081
Готов: http://127.0.0.1:8081
Handling connection for 8081

GET http://127.0.0.1:8081/readyz -> HTTP 200 (ожидается 200)
{
  "status": "ready"
}
BLOCK 12: exit=0

README block 13
Deleting cluster "mai-demo-e003796f" ...
Deleted nodes: ["mai-demo-e003796f-control-plane"]
 Container mai-compsystems-rabbitmq-1 Starting
 Container mai-compsystems-mongo-1 Starting
 Container mai-compsystems-calculator-1 Starting
 Container mai-compsystems-postgres-1 Starting
 Container mai-compsystems-rabbitmq-1 Started
 Container mai-compsystems-mongo-1 Started
 Container mai-compsystems-rabbitmq-1 Waiting
 Container mai-compsystems-mongo-1 Waiting
 Container mai-compsystems-calculator-1 Started
 Container mai-compsystems-postgres-1 Started
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-calculator-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-calculator-1 Healthy
 Container mai-compsystems-rabbitmq-1 Healthy
 Container mai-compsystems-mongo-1 Healthy
 Container mai-compsystems-notification-1 Starting
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-management-1 Starting
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-product-1 Starting
 Container mai-compsystems-inventory-1 Starting
 Container mai-compsystems-notification-1 Started
 Container mai-compsystems-management-1 Started
 Container mai-compsystems-product-1 Started
 Container mai-compsystems-inventory-1 Started
 Container mai-compsystems-rabbitmq-1 Waiting
 Container mai-compsystems-mongo-1 Waiting
 Container mai-compsystems-inventory-1 Waiting
 Container mai-compsystems-mongo-1 Healthy
 Container mai-compsystems-rabbitmq-1 Healthy
 Container mai-compsystems-inventory-1 Healthy
 Container mai-compsystems-order-1 Starting
 Container mai-compsystems-order-1 Started
 Container mai-compsystems-product-1 Waiting
 Container mai-compsystems-order-1 Waiting
 Container mai-compsystems-product-1 Healthy
 Container mai-compsystems-order-1 Healthy
 Container mai-compsystems-graphql-1 Starting
 Container mai-compsystems-graphql-1 Started
 Container mai-compsystems-inventory-1 Waiting
 Container mai-compsystems-calculator-1 Waiting
 Container mai-compsystems-notification-1 Waiting
 Container mai-compsystems-rabbitmq-1 Waiting
 Container mai-compsystems-order-1 Waiting
 Container mai-compsystems-management-1 Waiting
 Container mai-compsystems-postgres-1 Waiting
 Container mai-compsystems-graphql-1 Waiting
 Container mai-compsystems-product-1 Waiting
 Container mai-compsystems-mongo-1 Waiting
 Container mai-compsystems-management-1 Healthy
 Container mai-compsystems-order-1 Healthy
 Container mai-compsystems-notification-1 Healthy
 Container mai-compsystems-mongo-1 Healthy
 Container mai-compsystems-product-1 Healthy
 Container mai-compsystems-inventory-1 Healthy
 Container mai-compsystems-rabbitmq-1 Healthy
 Container mai-compsystems-calculator-1 Healthy
 Container mai-compsystems-postgres-1 Healthy
 Container mai-compsystems-graphql-1 Healthy
BLOCK 13: exit=0

LAB 5 COMPLETE
~~~~
