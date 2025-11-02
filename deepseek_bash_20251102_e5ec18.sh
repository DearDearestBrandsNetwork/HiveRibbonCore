# Deployment Script
#!/bin/bash
echo "🚀 Deploying #WhiteOperationsDivision Dashboard..."

# Create directory structure
mkdir -p white-operations-dashboard/{css,js,assets,config}

# Copy dashboard files
cp dashboard.html white-operations-dashboard/
cp dashboard-engine.js white-operations-dashboard/js/
cp styles.css white-operations-dashboard/css/

# Create package.json
cat > white-operations-dashboard/package.json << EOF
{
  "name": "white-operations-dashboard",
  "version": "1.0.0",
  "description": "#WhiteOperationsDivision AI Command Center",
  "main": "dashboard.html",
  "scripts": {
    "start": "python3 -m http.server 8080",
    "deploy": "npm run build && npm run serve"
  },
  "dependencies": {
    "bootstrap": "^5.3.0",
    "leaflet": "^1.9.4",
    "chart.js": "^4.3.0"
  }
}
EOF

echo "✅ Deployment package created!"
echo "📦 Package ready at: white-operations-dashboard/"