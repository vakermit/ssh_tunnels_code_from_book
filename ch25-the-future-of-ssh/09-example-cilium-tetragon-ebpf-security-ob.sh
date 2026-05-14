#!/usr/bin/env bash
# Example: Cilium Tetragon (eBPF security observability)
# Monitors SSH processes and enforces policies in-kernel

# Policy that detects and blocks SSH tunnels from unauthorized users:
apiVersion: cilium.io/v1alpha1
kind: TracingPolicy
metadata:
  name: ssh-tunnel-control
spec:
  kprobes:
    - call: "tcp_connect"
      syscall: false
      args:
        - index: 0
          type: "sock"
      selectors:
        - matchBinaries:
            - operator: In
              values: ["/usr/sbin/sshd"]
          matchActions:
            - action: Signal
              argSig: 9  # SIGKILL
          matchArgs:
            - index: 0
              operator: NotIn
              values: ["10.0.0.0/8"]  # Only allow internal destinations
