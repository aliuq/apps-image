FROM node:24.22.1-alpine3.24

ENV NODE_ENV=production \
    PORT=80 \
    HOST=0.0.0.0

WORKDIR /app

COPY ./app/dist ./dist
COPY ./server.js ./server.js

EXPOSE 80

CMD ["node", "/app/server.js"]
