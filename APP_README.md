#Toolkit

Python-пакет с CLI, содержащий калькулятор и конвертер величин.

## Собираем образ

Из корня проекта выполняем
```bash
docker build -t toolkit:1 .
```

## Запускаем контейнер

Запускаем с флагом --rm, после работы контейнер сам удалится
```bash
docker run --rm toolkit:1 calc "2 + 3 * 4"
```

## Запускаем с bind mount

```bash
docker run --rm \
    -v "${PWD}\src:/app/src" \
    toolkit:1 \
    calc "2 + 3 * 4"
```

## Docker hub

Образ выложен на Docker Hub
https://hub.docker.com/repository/docker/xc1ldy/toolkit
