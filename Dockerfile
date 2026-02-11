
# Node.js base image वापरतो
FROM node:18

# Container मध्ये working directory
WORKDIR /usr/src/app

# package.json आणि package-lock.json copy करून dependencies install करतो
COPY package*.json ./
RUN npm install

# बाकी project files copy करतो
COPY . .

# App चालवण्यासाठी port expose करतो
EXPOSE 3000

# Start command
CMD ["node", "app.js"]
