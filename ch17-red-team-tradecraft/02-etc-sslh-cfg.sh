#!/usr/bin/env bash
# /etc/sslh.cfg
listen:
(
    { host: "0.0.0.0"; port: "443"; }
);

protocols:
(
    { name: "ssh"; service: "ssh"; host: "localhost"; port: "22"; },
    { name: "tls"; service: "https"; host: "localhost"; port: "8443"; }
);
