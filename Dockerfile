FROM node:25.6.1-slim

RUN apt-get update -y \
  && apt-get install -y git curl jq ca-certificates

RUN mkdir /opt/glue_ops
WORKDIR /opt/glue_ops

COPY package.json package-lock.json ./

ENV NODE_USE_SYSTEM_CA=1

RUN npm install

COPY . .

RUN npm run build

RUN npm link
