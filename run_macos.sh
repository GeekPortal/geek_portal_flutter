#!/bin/bash

# Скрипт для запуска Flutter приложения на macOS без подписи кода

echo "Очистка проекта..."
flutter clean

echo "Получение зависимостей..."
flutter pub get

echo "Установка подов..."
cd macos
pod install
cd ..

echo "Сборка приложения с Hardened Runtime..."
cd macos
xcodebuild -workspace Runner.xcworkspace -scheme Runner -configuration Release -destination 'platform=macOS' CODE_SIGN_IDENTITY="" CODE_SIGNING_REQUIRED=NO CODE_SIGNING_ALLOWED=NO DEVELOPMENT_TEAM="" PROVISIONING_PROFILE_SPECIFIER=""

if [ $? -eq 0 ]; then
    echo "Сборка успешна! Запуск приложения..."
    open /Users/romensmini/Library/Developer/Xcode/DerivedData/Runner-baeipbvhgaqqwyexjmlhlazcuqkl/Build/Products/Release/geek_portal_flutter.app
else
    echo "Ошибка сборки"
    exit 1
fi
