# ============================
# Stage 1: Build the application
# ============================
FROM node:20-alpine AS builder

WORKDIR /app

# Install git (alpine images don’t include it by default)
RUN apk add --no-cache git

# Clone your GitHub repository
RUN git clone https://github.com/Ganeshbabu1917/LEARNING-HUB-FRONTEND.git .

# Install dependencies
RUN npm install

# Build the production-ready files
RUN npm run build


# ============================
# Stage 2: Serve the application using Nginx
# ============================
FROM nginx:stable-alpine

# Copy built files from builder stage
COPY --from=builder /app/dist /usr/share/nginx/html

# Expose default web port
EXPOSE 80

# Start Nginx server
CMD ["nginx", "-g", "daemon off;"]
