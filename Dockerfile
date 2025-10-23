FROM node:20-alpine
WORKDIR /app
RUN npm install meshcentral --production
RUN mkdir -p /app/meshcentral-data /app/meshcentral-files
COPY meshcentral-data/config.json /app/meshcentral-data/config.json
ENV PORT=8080
CMD ["node", "node_modules/meshcentral"]
