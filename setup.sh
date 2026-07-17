sudo mkdir -p /usr/local/bin

sudo tee /usr/local/bin/openscad >/dev/null <<'EOF'
#!/bin/sh
exec /Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD "$@"
EOF

sudo chmod +x /usr/local/bin/openscad