#!/usr/bin/env bash
# Batch mode — execute commands from a file
cat > /tmp/sftp-commands.txt << 'EOF'
cd /var/www/uploads
put report-2024.pdf
put quarterly-data.xlsx
chmod 644 report-2024.pdf
chmod 644 quarterly-data.xlsx
ls -la
EOF

sftp -b /tmp/sftp-commands.txt user@server

# Inline batch with heredoc
sftp user@server << 'EOF'
cd /backups
get latest-backup.tar.gz
bye
EOF
