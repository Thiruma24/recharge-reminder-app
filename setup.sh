#!/bin/bash

echo "🚀 Setting up Recharge Reminder Development Environment..."

# Create directory structure
mkdir -p mobile backend

# Setup Backend
cd backend
if [ ! -f package.json ]; then
    npm init -y
    npm install express mongoose cors dotenv bcryptjs jsonwebtoken
    npm install -D nodemon
fi

# Create basic backend structure
mkdir -p src/models src/routes src/middleware
touch src/server.js .env

cd ..

# Setup Mobile App
cd mobile
if [ ! -f package.json ]; then
    npx create-expo-app . --template blank-typescript --yes
    npm install axios react-native-paper @react-navigation/native @react-navigation/stack
fi

cd ..

echo "✅ Setup complete! Your development environment is ready."
echo "📱 Mobile app: cd mobile && npm start"
echo "🔧 Backend API: cd backend && npm run dev"
