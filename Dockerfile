# ---------- Stage 1: Build Frontend ----------
FROM node:20-alpine AS frontend-builder
WORKDIR /app

# Copy only package.json first for caching
COPY front/frontend/package*.json ./
RUN npm ci

# Copy frontend source and build
COPY front/frontend/ ./
RUN npm run build

# ---------- Stage 2: Build Backend ----------
FROM python:3.13-slim
WORKDIR /app

# Install backend dependencies
COPY back/backend/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy backend source
COPY back/backend/app ./app

# Copy frontend build from previous stage
COPY --from=frontend-builder /app/dist ./app/frontend_dist

ENV ENV=dev
EXPOSE 8000

CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]
