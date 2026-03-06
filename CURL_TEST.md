# Quick Test Commands

## Change IP address to your server: 172.31.1.122

### Test 1: POST - Create/Update Package

```bash
curl -X POST "http://172.31.1.122:8000/api/package/com.example.app" \
  -H "Content-Type: application/json" \
  -d '{"apk": "https://example.com/app-v1.0.apk", "versionCode": "1000", "autoUpdate": "true"}'
```

Expected Response:
```json
{
  "message": "Package 'com.example.app' updated successfully",
  "data": {
    "apk": "https://example.com/app-v1.0.apk",
    "versionCode": "1000",
    "autoUpdate": "true"
  }
}
```

---

### Test 2: GET - Retrieve Package Info

```bash
curl -X GET "http://172.31.1.122:8000/api/package/com.example.app"
```

Expected Response:
```json
{
  "apk": "https://example.com/app-v1.0.apk",
  "versionCode": "1000",
  "autoUpdate": "true"
}
```

---

## Run on Server (Linux)

```bash
# SSH to server
ssh user@172.31.1.122

# Navigate to project folder
cd /opt/apk-server

# Start with docker-compose
docker-compose up --build -d

# Check logs
docker-compose logs -f

# Stop when done
docker-compose down
```
