FROM registry.gitlab.com/clecherbauer/docker-images/node-nginx:14-buster

COPY . /var/source
WORKDIR /var/source
RUN /var/source/.devops/docker/frontend/build.sh
CMD su www-data -s /bin/bash -c "npm run serve"
