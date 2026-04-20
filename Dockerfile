FROM mongodb/mongodb-community-server:8.0-ubi8-slim

COPY ./Migrations /docker-entrypoint-initdb.d

EXPOSE 27017

USER mongod