# Download and run immediately
curl -fsSL https://deardearestbrands.com/downloads/white-operations-dashboard | bash

# Or using Docker
docker run -p 8080:80 deardearestbrands/white-operations-dashboard:latest

# Development setup
git clone https://github.com/deardearestbrands/white-operations-dashboard
cd white-operations-dashboard
npm install
npm start