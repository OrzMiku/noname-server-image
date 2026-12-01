# noname-server-image

[无名杀](https://github.com/libnoname/noname)联机服务端（`@noname/server`）容器镜像。

## 使用方法

### Docker

```bash
docker pull ghcr.io/orzmiku/noname-server-image:nightly

docker run -d \
  --name noname-server \
  --restart unless-stopped \
  -p 8082:8082 \
  ghcr.io/orzmiku/noname-server-image:nightly
```

### Docker Compose

```yaml
services:
  noname-server:
    image: ghcr.io/orzmiku/noname-server-image:nightly
    container_name: noname-server
    restart: unless-stopped
    ports:
      - "8082:8082"
```

```bash
docker compose up -d
```

## 端口与环境变量

- `PORT`：服务监听端口，默认为 `8082`。
