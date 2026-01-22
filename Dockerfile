# Base image with Node.js
FROM node:18-alpine

# Set working directory
WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy remaining files
COPY . .

# Build Klaro core (creates klaro-no-translations.js even if translations fail)
RUN cd klaro && npm install && npm run make || true

# Run Vite build (you can also replace with Webpack)
RUN npm run build

# Optional: Entrypoint for Dev or Watch
CMD ["npm", "run", "build"]