#!/usr/bin/env bash
set -euo pipefail

# Isolated deployment script for Ignis (kah-back + kah-front)
# Usage:
#   sudo DOMAIN=ignis-0g.space bash deploy/deploy.sh
#   # Or on a subdomain to avoid touching an existing site:
#   sudo DOMAIN=quiz.ignis-0g.space bash deploy/deploy.sh

DOMAIN="${DOMAIN:-ignis-0g.space}"
SCHEME="${SCHEME:-https}"
APP_DIR="${APP_DIR:-/opt/igniska}"
BACK_PORT="${BACK_PORT:-4100}"
FRONT_PORT="${FRONT_PORT:-3100}"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "==> Deploying Ignis to ${APP_DIR} for ${SCHEME}://${DOMAIN}"
echo "    Backend port:  ${BACK_PORT}"
echo "    Frontend port: ${FRONT_PORT}"

# 1. Check Node.js >= 22.12
if ! command -v node >/dev/null 2>&1; then
  echo "ERROR: Node.js is not installed. Install Node.js >= 22.12 first." >&2
  exit 1
fi
NODE_VER="$(node -v | sed 's/^v//')"
NODE_MAJOR="${NODE_VER%%.*}"
if [ "$NODE_MAJOR" -lt 22 ]; then
  echo "ERROR: Node.js >= 22.12 required, found v${NODE_VER}" >&2
  exit 1
fi

# 2. Check free ports (unless already used by igniska itself)
for p in "$BACK_PORT" "$FRONT_PORT"; do
  if ss -tln | grep -qE "[:.]${p}[[:space:]]"; then
    echo "WARNING: Port ${p} is currently in use (if redeploying igniska, it will be restarted)."
  fi
done

# 3. Copy source to isolated directory without overwriting existing DB or .env
mkdir -p "${APP_DIR}"
rsync -a --delete \
  --exclude 'node_modules' \
  --exclude '.next' \
  --exclude 'dist' \
  --exclude '.env' \
  --exclude '.env.local' \
  --exclude 'prisma/*.db*' \
  "${SRC_DIR}/" "${APP_DIR}/"

# 4. Backend setup & build
cd "${APP_DIR}/kah-back"
cat > .env <<EOF
DATABASE_URL="file:${APP_DIR}/kah-back/prisma/igniska.db"
PORT=${BACK_PORT}
CORS_ORIGINS="https://${DOMAIN},http://${DOMAIN}"
EOF

npm ci
npm run db:generate
npm run db:push
npm run db:seed
npm run build

# 5. Frontend setup & build (NEXT_PUBLIC_* must be set before next build)
cd "${APP_DIR}/kah-front"
cat > .env.local <<EOF
NEXT_PUBLIC_API_URL=${SCHEME}://${DOMAIN}
NEXT_PUBLIC_SOCKET_URL=${SCHEME}://${DOMAIN}
EOF

npm ci
npm run build

# 6. Install systemd services (completely isolated)
cat > /etc/systemd/system/igniska-back.service <<EOF
[Unit]
Description=Ignis Quiz Backend (kah-back)
After=network.target

[Service]
Type=simple
WorkingDirectory=${APP_DIR}/kah-back
Environment=NODE_ENV=production
ExecStart=$(command -v node) dist/server.js
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF

cat > /etc/systemd/system/igniska-front.service <<EOF
[Unit]
Description=Ignis Quiz Frontend (kah-front)
After=network.target igniska-back.service

[Service]
Type=simple
WorkingDirectory=${APP_DIR}/kah-front
Environment=NODE_ENV=production
ExecStart=${APP_DIR}/kah-front/node_modules/.bin/next start -p ${FRONT_PORT}
Restart=always
RestartSec=3

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now igniska-back igniska-front
systemctl restart igniska-back igniska-front

# 7. Configure Nginx if installed
if command -v nginx >/dev/null 2>&1; then
  NGINX_CONF="/etc/nginx/sites-available/igniska-${DOMAIN}.conf"
  sed -e "s|__DOMAIN__|${DOMAIN}|g" \
      -e "s|__BACK_PORT__|${BACK_PORT}|g" \
      -e "s|__FRONT_PORT__|${FRONT_PORT}|g" \
      "${APP_DIR}/deploy/nginx-igniska.conf" > "${NGINX_CONF}"
  ln -sf "${NGINX_CONF}" "/etc/nginx/sites-enabled/igniska-${DOMAIN}.conf"
  nginx -t && systemctl reload nginx
  echo "==> Nginx configured for ${DOMAIN}. If SSL is needed, run:"
  echo "    sudo certbot --nginx -d ${DOMAIN}"
else
  echo "WARNING: nginx not found. Configure your reverse proxy to:"
  echo "  /api/ and /socket.io/ -> http://127.0.0.1:${BACK_PORT}"
  echo "  /                     -> http://127.0.0.1:${FRONT_PORT}"
fi

echo "==> Done! Check status with:"
echo "    systemctl status igniska-back igniska-front --no-pager"
