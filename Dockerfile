FROM node:20-alpine

ENV NODE_ENV=production
ENV PORT=8080
EXPOSE 8080/tcp

WORKDIR /app

RUN apk add --upgrade --no-cache python3 make g++ git
RUN npm install -g pnpm

COPY package.json pnpm-lock.yaml* ./
RUN pnpm install --prod

COPY . .

ENTRYPOINT [ "node" ]
CMD ["src/index.js"]
