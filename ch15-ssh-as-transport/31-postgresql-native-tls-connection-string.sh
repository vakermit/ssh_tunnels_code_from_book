#!/usr/bin/env bash
# PostgreSQL native TLS connection string:
psql "host=db.example.com port=5432 dbname=mydb user=app \
    sslmode=verify-full sslcert=/etc/ssl/client.crt \
    sslkey=/etc/ssl/client.key sslrootcert=/etc/ssl/ca.crt"
