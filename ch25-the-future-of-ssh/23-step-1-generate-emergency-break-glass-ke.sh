#!/usr/bin/env bash
# Step 1: Generate emergency "break glass" keys (stored offline/in vault)
ssh-keygen -t ed25519 -f break_glass_key -C "EMERGENCY-ONLY-$(date +%Y)" -N "$(openssl rand -hex 32)"
# That passphrase goes in a physical safe or HSM

# Step 2: Pre-deploy the public key to critical bastion hosts
# Add to a SEPARATE authorized_keys file that's only consulted during emergencies:
# /etc/ssh/emergency_authorized_keys

# sshd_config:
# AuthorizedKeysFile .ssh/authorized_keys /etc/ssh/emergency_authorized_keys

# Step 3: Document the procedure
cat > break_glass_procedure.md << 'EOF'
# Break Glass SSH Access Procedure
1. Retrieve physical key from safe (requires 2 people)
2. Retrieve passphrase from HSM/vault
3. Connect to bastion: ssh -i break_glass_key emergency@bastion.corp.com
4. Establish tunnels to affected systems
5. Diagnose and resolve the outage
6. Document all commands run (session is logged)
7. Return physical key to safe
8. Rotate the break glass key within 24 hours
9. File incident report
EOF

# Step 4: Test quarterly (without actually using it in production)
# Spin up a lab bastion, verify the key works, verify session logging works
ssh -i break_glass_key -o IdentitiesOnly=yes emergency@lab-bastion
# Run diagnostics, establish a tunnel, verify everything works
