## Stage 1
# Base image of stage 1
FROM node AS builder 

# Set working directory
WORKDIR /app

# Copy app files and install dependencies
COPY . . 
RUN npm install


## Stage 2 
# Base image of stage 2
FROM node AS production

# Set working directory
WORKDIR /app

# Copy file from stage builder
COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/index.js .
COPY --from=builder /app/package.json .
COPY --from=builder /app/package-lock.json .

# Set the port
EXPOSE 10001

# Run the app
CMD ["node", "index.js"]