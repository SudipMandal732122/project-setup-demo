
# Node.js runtime
FROM node:24.23.0-bookworm-slim

# Application working directory
WORKDIR /app

# Disable Next.js telemetry
ENV NEXT_TELEMETRY_DISABLED=1

# Copy dependency manifests
COPY package.json package-lock.json ./

# Install reproducible dependencies
RUN npm ci

# Copy application source
COPY . .

# Next.js development port
EXPOSE 3000

# Start development server
CMD ["npm", "run", "dev", "--", "--hostname", "0.0.0.0"]
