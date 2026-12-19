# cleanstart/openldap starts "slapd -u ldap -g ldap", but ships neither that
# user nor a shell: prepare both in a helper stage and copy them over
ARG VENDOR_IMAGE_PREFIX=""
ARG OPENLDAP_IMAGE=${VENDOR_IMAGE_PREFIX}docker.io/cleanstart/openldap:latest

FROM ${OPENLDAP_IMAGE} AS openldap

FROM ${VENDOR_IMAGE_PREFIX}docker.io/library/alpine:latest AS prep
COPY --from=openldap /etc/passwd /etc/group /out/etc/
RUN grep -q '^ldap:' /out/etc/group || echo 'ldap:x:103:ldap' >>/out/etc/group; \
    grep -q '^ldap:' /out/etc/passwd || echo 'ldap:x:102:103::/var/lib/openldap:/sbin/nologin' >>/out/etc/passwd; \
    mkdir -p /out/lib/openldap/openldap-data /out/run/openldap && \
    chown -R 102:103 /out/lib/openldap /out/run/openldap && chmod 700 /out/lib/openldap /out/run/openldap

FROM openldap
COPY --from=prep /out/etc/ /etc/
COPY --from=prep --chown=102:103 /out/lib/ /var/lib/
COPY --from=prep --chown=102:103 /out/run/ /run/
