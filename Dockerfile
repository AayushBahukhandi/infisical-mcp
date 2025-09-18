FROM node:24-slim

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source code
COPY . .

# Build the TypeScript code
RUN npm run build

# Make the script executable
RUN chmod +x dist/index.js

# Start the MCP server
ENTRYPOINT ["node", "dist/index.js"]
