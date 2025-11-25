# --- 建立階段（builder）---
FROM node:22-slim AS builder

WORKDIR /app

# 先複製 package 檔，安裝依賴（利用快取）
COPY package*.json ./
RUN npm install

# 複製其他程式碼，並 build
COPY . .
RUN npm run build

# --- 執行階段（runtime）---
FROM node:22-slim AS runner

WORKDIR /app

ENV NODE_ENV=production

# 只複製執行需要的檔案（比較瘦）
COPY package*.json ./
RUN npm install --omit=dev

# 從 builder 拿出 build 好的檔案
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/public ./public

EXPOSE 3000

# 正式環境用 next start
CMD ["npm", "run", "start"]
