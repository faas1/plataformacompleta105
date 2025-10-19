#!/bin/bash

# Start the integrated server (includes Vite middleware in development)
echo "Starting integrated server (Express + Vite) on port 5000..."
PORT=5000 NODE_ENV=development node simple-server.js
