FROM node:22-alpine

WORKDIR /app

COPY package*.json ./
COPY prisma ./prisma/

# Install the dependencies
RUN npm install

# This creates the client inside the container
RUN npx prisma generate 

# Copy the rest of the application code
COPY . .

# Expose the port that the app runs on
EXPOSE 5003
# Define the command to run your application
CMD ["node", "./src/server.js"]