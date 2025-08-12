# Многоэтапная сборка Flutter приложения
FROM ubuntu:22.04 AS builder

# Установка зависимостей для сборки
RUN apt-get update && apt-get install -y \
    curl \
    unzip \
    git \
    && rm -rf /var/lib/apt/lists/*

# Установка Flutter
ENV FLUTTER_HOME=/flutter
ENV PATH=$FLUTTER_HOME/bin:$PATH
RUN git clone https://github.com/flutter/flutter.git -b stable $FLUTTER_HOME

# Копирование проекта
WORKDIR /app
COPY . .

# Установка зависимостей
RUN flutter pub get

# Сборка web версии
RUN flutter build web --release

# Финальный образ с nginx
FROM nginx:alpine

# Копирование собранных файлов
COPY --from=builder /app/build/web /usr/share/nginx/html

# Настройка nginx для SPA
RUN echo 'server { \
    listen 80; \
    root /usr/share/nginx/html; \
    index index.html; \
    location / { \
        try_files $uri $uri/ /index.html; \
    } \
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg)$ { \
        expires 1y; \
        add_header Cache-Control "public, immutable"; \
    } \
}' > /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
