# INTENTIONAL VULNERABILITY: Using an outdated and unsupported base image (Node 14)
# This will trigger Trivy container scanning alerts.
FROM node:14

WORKDIR /usr/src/app

COPY package*.json ./

RUN npm install

COPY . .

EXPOSE 3000

# INTENTIONAL VULNERABILITY: Running as root (default). 
# A secure Dockerfile would use a non-root user like `USER node`
CMD [ "npm", "start" ]
