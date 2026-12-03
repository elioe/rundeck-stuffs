ARG RD_IMAGE
FROM ${RD_IMAGE}

ARG KEYSTORE_PASSWORD=adminadmin
ARG SSL_DNAME="CN=localhost, OU=Lab, O=Rundeck lab, C=US"

# Self-signed keystore and truststore for the built-in HTTPS connector.
# The image's server/config/ssl.properties expects etc/keystore with password adminadmin.
RUN keytool -genkeypair -noprompt \
      -keystore etc/keystore -alias rundeckssl \
      -keyalg RSA -keysize 2048 -validity 825 \
      -dname "${SSL_DNAME}" \
      -keypass "${KEYSTORE_PASSWORD}" -storepass "${KEYSTORE_PASSWORD}" && \
    cp etc/keystore etc/truststore

EXPOSE 4443
