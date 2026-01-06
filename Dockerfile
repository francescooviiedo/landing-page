# Use official Node.js 16 image for compatibility
FROM node:16

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package.json package-lock.json* ./
RUN npm install

# Copy all source files
COPY . .

# Expose Next.js default port
EXPOSE 3000

# Start Next.js app
CMD ["npm", "run", "dev"]
