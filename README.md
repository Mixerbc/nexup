# nexup

Página de redirección para Magno Rewards en `/QRMAGNO`.

## Stack

- HTML/CSS/JS estático
- Nginx (Alpine) en el puerto interno **80**
- Cloudflare Tunnel vía `cloudflared` (token incluido en `docker-compose.yml`)

No usa Node.js, React, PostgreSQL ni backend.

## Ruta

`https://nexup.com.mx/QRMAGNO`

- Android → Google Play
- iOS → App Store
- Escritorio → botones de descarga

## Docker

```powershell
docker compose down
docker compose up -d --build
docker compose ps
```

Prueba local:

- http://localhost:3069 → redirige a `/QRMAGNO/`
- http://localhost:3069/QRMAGNO

Publicación de puertos: `3069:80` (host Windows → nginx en el contenedor).
