# APK Server

Python server API để quản lý thông tin APK packages.

## Cấu trúc Project

```
apk-server/
├── src/
│   └── main.py           # Flask application
├── requirements.txt      # Python dependencies
├── Dockerfile           # Docker configuration
├── docker-compose.yml   # Docker compose configuration
└── README.md            # This file
```

## Chạy Server

### Local (Without Docker)

```bash
pip install -r requirements.txt
python src/main.py
```

Server sẽ chạy tại `http://localhost:8000`

### Docker

```bash
# Build image
docker build -t apk-server .

# Run container
docker run -p 8000:8000 apk-server
```

### Docker Compose

```bash
docker-compose up --build
```

## API Endpoints

### 1. Health Check
- **GET** `/`
- Response: `{"status": "ok", "message": "APK Server is running"}`

### 2. Get Package Info
- **GET** `/api/package/{packagename}`
- Response: `{"apk": "https://...", "versionCode": "1000", "autoUpdate": "true"}`
- Status: 200 (found), 404 (not found)

### 3. Create/Update Package
- **POST** `/api/package/{packagename}`
- Body:
  ```json
  {
    "apk": "https://example.com/app.apk",
    "versionCode": "1000",
    "autoUpdate": "true"
  }
  ```
- Response: `{"message": "Package updated successfully", "data": {...}}`

### 4. List All Packages
- **GET** `/api/packages`
- Response: All stored packages

## Test Commands

### 1. POST - Create/Update Package

```bash
curl -X POST "http://172.31.1.122:8000/api/package/com.example.app" \
  -H "Content-Type: application/json" \
  -d '{
    "apk": "https://example.com/app-v1.0.apk",
    "versionCode": "1000",
    "autoUpdate": "true"
  }'
```

### 2. GET - Retrieve Package Info

```bash
curl -X GET "http://172.31.1.122:8000/api/package/com.example.app"
```

## Cách triển khai trên Server Linux (172.31.1.122)

### 1. SSH vào server

```bash
ssh user@172.31.1.122
```

### 2. Clone hoặc upload project

```bash
cd /opt
git clone <your-repo-url> apk-server
# hoặc upload folder
```

### 3. Cài đặt Docker (nếu chưa có)

```bash
sudo apt-get update
sudo apt-get install -y docker.io docker-compose
sudo usermod -aG docker $USER
```

### 4. Build và chạy

```bash
cd /opt/apk-server
docker-compose up --build -d
```

### 5. Kiểm tra logs

```bash
docker-compose logs -f
```

## Thông tin Stack

- **Framework**: FastAPI
- **Server**: Uvicorn
- **Python**: 3.11
- **Docker**: Support Linux/Mac/Windows
- **Port**: 8000
- **Memory Storage**: Dictionary (không có database)
