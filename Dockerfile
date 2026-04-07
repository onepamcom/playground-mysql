FROM mysql:8.0

ARG BUILD_DATE

LABEL org.opencontainers.image.title="OnePAM Playground — MySQL" \
      org.opencontainers.image.description="MySQL 8.0 sandbox with sample data for the OnePAM playground. Isolated database target for testing query logging, credential rotation, just-in-time access provisioning, and SQL-level policy enforcement." \
      org.opencontainers.image.vendor="OnePAM" \
      org.opencontainers.image.authors="OnePAM <support@onepam.com>" \
      org.opencontainers.image.url="https://onepam.com" \
      org.opencontainers.image.source="https://onepam.com" \
      org.opencontainers.image.documentation="https://onepam.com/docs" \
      org.opencontainers.image.licenses="Proprietary" \
      org.opencontainers.image.created="${BUILD_DATE}" \
      org.opencontainers.image.base.name="mysql:8.0" \
      org.opencontainers.image.ref.name="onepam/playground-mysql"

ENV MYSQL_USER=demo
ENV MYSQL_PASSWORD=demo
ENV MYSQL_DATABASE=playground
ENV MYSQL_ROOT_PASSWORD=playground-root-reset-hourly

COPY init.sql /docker-entrypoint-initdb.d/init.sql

EXPOSE 3306
