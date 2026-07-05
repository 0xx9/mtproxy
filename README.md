# mtproxy

Telegram MTProto proxy setup. Wraps the official Docker image so you don't have to compile anything.

Useful if you want to give people in restricted networks a way to reach Telegram.

## Quick start

```bash
cp .env.example .env
./start.sh
```

`start.sh` generates a random secret if you haven't set one yet.

## Config (.env)

| Variable | Description |
|----------|-------------|
| `SECRET` | 32-char hex secret. Generate: `head -c 16 /dev/urandom \| xxd -ps` |
| `PORT` | Port clients connect to (default 443) |
| `TAG` | Proxy tag from [@MTProxybot](https://t.me/MTProxybot) |
| `WORKERS` | Number of worker processes |

## Register your proxy

1. Start the proxy
2. Open [@MTProxybot](https://t.me/MTProxybot) on Telegram
3. Send `/newproxy` and follow the steps
4. Put the tag you get into `TAG` in `.env`
5. `docker compose restart`

## Connect link

```
tg://proxy?server=YOUR_SERVER_IP&port=PORT&secret=SECRET
```

For random padding mode (some ISPs need this), prefix secret with `dd`.

## Manual / from source

If you prefer building from source instead of Docker, see the [official MTProxy repo](https://github.com/TelegramMessenger/MTProxy).

## Stop

```bash
docker compose down
```
