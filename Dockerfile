FROM node:22-bookworm-slim
WORKDIR /app
RUN npm install --global pnpm@10.18.0
ADD otohaya.tar.gz ./
RUN CI=1 pnpm install --frozen-lockfile && pnpm build
ENV NODE_ENV=production
ENV PORT=3000
EXPOSE 3000
CMD ["node", "dist/index.js"]
