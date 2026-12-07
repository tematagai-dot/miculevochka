FROM node:24-alpine
WORKDIR /app

COPY package.json server.mjs schema.sql backup.mjs ./
COPY public ./public
RUN mkdir -p /app/data

ENV HOST=0.0.0.0
ENV PORT=3000
ENV COOKIE_SECURE=1
ENV DB_PATH=/app/data/app.sqlite

EXPOSE 3000
CMD ["node", "server.mjs"]
