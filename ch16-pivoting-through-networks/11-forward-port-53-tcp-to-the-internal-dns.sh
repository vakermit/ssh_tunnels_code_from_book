#!/usr/bin/env bash
# Forward port 53 TCP to the internal DNS server
ssh -L 5353:10.10.20.2:53 user@pivot1

# Then use dig pointing to localhost (must use +tcp since SSH only forwards TCP)
dig @localhost -p 5353 +tcp AXFR internal.corp
dig @localhost -p 5353 +tcp ANY internal.corp
