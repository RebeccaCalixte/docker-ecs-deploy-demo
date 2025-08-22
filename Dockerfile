# Use the official Node.js base image
FROM node:18
# Set working directory
WORKDIR /app
# Copy package.json and install dependencies
COPY package*.json ./
RUN npm install
# Copy all source code
COPY . .
# Expose port
EXPOSE 3000
# Run the app
CMD ["node", "app.js"]