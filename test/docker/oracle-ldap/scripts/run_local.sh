#!/usr/bin/env bash
export MSYS_NO_PATHCONV=1
export CONTAINER=dblib-ldap
docker stop $CONTAINER
docker rm $CONTAINER
DIR=$(dirname $0)
cd ..
WD=$(realpath .)

# latest openldap plus the ldap user, see ../Dockerfile
docker build --pull --build-arg VENDOR_IMAGE_PREFIX="$VENDOR_IMAGE_PREFIX" -t tnscli-ldap:latest . || exit 1

docker run -d \
  --name $CONTAINER \
  --hostname ldap \
  -v $WD/certs:/certs \
  -v $WD/ldif:/ldif \
  -v $WD/etc/slapd.conf:/etc/openldap/slapd.conf \
  -p 1389:389 -p 1636:636 \
  tnscli-ldap:latest
scripts/modify_config.sh
scripts/modify_entries.sh
scripts/show_entries.sh