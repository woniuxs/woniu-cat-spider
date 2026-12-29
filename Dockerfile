FROM node:20-slim
WORKDIR /app
COPY package.json index.js ./
ENV NODE_ENV=production
ENV PORT=8888
ENV MINI_MIRROR=0
EXPOSE 8888
CMD ["node", "index.js"]
