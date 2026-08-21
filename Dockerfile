FROM node:20-alpine AS base

WORKDIR /app

RUN apk add --no-libc-dev python3 make g++

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build

EXPOSE 9000

CMD ["npm", "run", "start"]