FROM registry.gitlab.com/clecherbauer/docker-images/python:3.8-debian-bullseye

ENV PYTHONPATH=/app/api:/app/api/.pydeps

WORKDIR /var/source
COPY . /var/source
RUN /var/source/.devops/docker/api/build.sh

WORKDIR /app
ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]

CMD gunicorn -b :8080 --reload api.wsgi:api --user www-data --log-level=INFO --capture-output --access-logfile=- --workers=$(expr $(nproc) - 1)

EXPOSE 8080
