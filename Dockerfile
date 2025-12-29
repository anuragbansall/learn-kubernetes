FROM node:18-alpine AS base

WORKDIR /app

COPY package*.json ./

# Install only production dependencies 
RUN npm ci --omit=dev

COPY . .

# Run the application as a non-root user - node is a default user in the node image
USER node
EXPOSE 3000
ENV NODE_ENV=production
CMD [ "npm", "start" ]