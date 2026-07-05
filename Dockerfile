# Our node app is based on `18-alpine` image 
FROM node:18-alpine

# Setting up the environment variables needed:
ENV DOMAIN="http://localhost:3000" \
PORT=3000 \
STATIC_DIR="./client" \
PUBLISHABLE_KEY="pk_test_51ToVQ32REpIodxgt7fHTpEHeUCfWFXYCPxGPbWWhofPYPU6t9izCI2aXpCAXGt1pC95GVld7DLo1FTk3hco5iSwX00pCPsOQJS" \
SECRET_KEY="sk_test_51ToVQ32REpIodxgtNp6SEXybifgVeqx079dKPd8rOqnLkLtDDsHAOLWQodeme9Y9iFvDwpAqkSYTzUDjorxWpJAL00uzjystbZ"

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 3000

CMD ["node", "server.js"]
