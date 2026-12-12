# Stage 1: Build the application
FROM node:22 AS build-env
WORKDIR /app

# Install dependencies first for better layer caching
COPY package*.json ./
RUN npm install --production

# Copy source code and build the production bundle
COPY . .
RUN npm run build

# Stage 2: Final minimal distroless image
FROM gcr.io/distroless/nodejs22
# Copy only the compiled static files from the builder stage
COPY --from=build-env /app /app
WORKDIR /app
CMD ["hello.js"]


