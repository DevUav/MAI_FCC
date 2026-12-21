FROM node:20

# set working directory
WORKDIR /usr/src/app

# add `/app/node_modules/.bin` to $PATH
ENV PATH /app/node_modules/.bin:$PATH

# Install app dependencies
# A wildcard is used to ensure both package.json AND package-lock.json are copied
# where available (npm@5+)
COPY package.json ./
COPY package-lock.json ./
RUN npm install 

# Bundle app source
COPY . .

EXPOSE 8080
CMD [ "npm", "run", "dev" ]
