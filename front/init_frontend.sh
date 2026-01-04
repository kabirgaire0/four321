#!/bin/bash
set -e

FRONT_ROOT="./frontend"

echo "Creating React app in $FRONT_ROOT"

# Check Node
if ! command -v node &> /dev/null; then
  echo "Node.js is not installed. Install it first."
  exit 1
fi

# Create React app using Vite (modern, fast, sane)
npm create vite@latest $FRONT_ROOT -- --template react

cd $FRONT_ROOT

echo "Installing dependencies"
npm install

echo ""
echo "Frontend setup complete."
echo "Run it with:"
echo "  cd frontend"
echo "  npm run dev"


chmod +x init_frontend.sh
./init_front.sh
