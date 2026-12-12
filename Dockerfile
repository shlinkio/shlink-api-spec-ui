FROM node:26.14-alpine AS node
COPY . /shlink-api-spec
RUN cd /shlink-api-spec && \
    npm ci && \
    node --run build

FROM nginx:1.31.10-alpine
LABEL maintainer="Alejandro Celaya <alejandro@alejandrocelaya.com>"
RUN rm -r /usr/share/nginx/html && rm /etc/nginx/conf.d/default.conf
COPY config/docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=node /shlink-api-spec/build /usr/share/nginx/html
