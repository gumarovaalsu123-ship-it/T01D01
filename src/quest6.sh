#!/bin/bash
# quest6.sh — генерация main.key с помощью скриптов из ai_help

# Перейти в директорию ai_help
cd "$(dirname "$0")"

# 1. Запустить генератор ключей
bash keygen.sh

# 2. Удалить все не-.key файлы из папки key (иначе unifier.sh выдаст ошибку)
rm -f key/file*

# 3. Запустить объединитель
bash unifier.sh

# 4. Проверить результат
if [ -f main.key ]; then
  echo "Файл main.key успешно создан:"
  cat main.key
else
  echo "Ошибка: main.key не создан."
fi