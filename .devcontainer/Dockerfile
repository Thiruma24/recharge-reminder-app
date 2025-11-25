FROM mcr.microsoft.com/devcontainers/typescript-node:18

# Install Expo CLI and React Native dependencies
RUN npm install -g @expo/cli react-native-cli

# Install MongoDB shell and tools
RUN wget -qO - https://www.mongodb.org/static/pgp/server-6.0.asc | apt-key add - \
    && echo "deb [ arch=amd64,arm64 ] https://repo.mongodb.org/apt/ubuntu focal/mongodb-org/6.0 multiverse" | tee /etc/apt/sources.list.d/mongodb-org-6.0.list \
    && apt-get update \
    && apt-get install -y mongodb-mongosh

# Clean up
RUN apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /workspaces/recharge-reminder-app
