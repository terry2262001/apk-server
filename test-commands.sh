#!/bin/bash

# APK Server Test Commands
# Replace 172.31.1.122 with your actual server IP

SERVER="http://172.31.1.122:8000"

echo "=== APK Server Test Commands ==="
echo ""

# Test 1: Health Check
echo "1. Health Check:"
echo "curl -X GET $SERVER/"
echo ""

# Test 2: Create/Update Package - example 1
echo "2. Create/Update Package (com.example.app):"
echo "curl -X POST \"$SERVER/api/package/com.example.app\" \\"
echo "  -H \"Content-Type: application/json\" \\"
echo "  -d '{\"apk\": \"https://example.com/app-v1.0.apk\", \"versionCode\": \"1000\", \"autoUpdate\": \"true\"}'"
echo ""

# Test 3: Get Package Info
echo "3. Get Package Info (com.example.app):"
echo "curl -X GET \"$SERVER/api/package/com.example.app\""
echo ""

# Test 4: Create/Update Package - example 2 (different package)
echo "4. Create/Update Another Package (com.game.adventure):"
echo "curl -X POST \"$SERVER/api/package/com.game.adventure\" \\"
echo "  -H \"Content-Type: application/json\" \\"
echo "  -d '{\"apk\": \"https://cdn.com/game-v2.5.apk\", \"versionCode\": \"2500\", \"autoUpdate\": \"false\"}'"
echo ""

# Test 5: List all packages
echo "5. List All Packages:"
echo "curl -X GET \"$SERVER/api/packages\""
echo ""

# Test 6: Update existing package
echo "6. Update Existing Package (com.example.app):"
echo "curl -X POST \"$SERVER/api/package/com.example.app\" \\"
echo "  -H \"Content-Type: application/json\" \\"
echo "  -d '{\"apk\": \"https://example.com/app-v1.1.apk\", \"versionCode\": \"1100\", \"autoUpdate\": \"true\"}'"
echo ""

# Test 7: Get updated package
echo "7. Get Updated Package (com.example.app):"
echo "curl -X GET \"$SERVER/api/package/com.example.app\""
