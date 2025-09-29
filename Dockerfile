# Dockerfile
FROM node:18-alpine

# App directory banayein
WORKDIR /usr/src/app

# App dependencies copy karein
COPY package*.json ./
RUN npm install

# App source code copy karein
COPY . .

# App ka port expose karein
EXPOSE 8080

# App run karein
CMD [ "node", "app.js" ]