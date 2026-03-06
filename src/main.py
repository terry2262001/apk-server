from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from typing import Optional

app = FastAPI(title="APK Server", version="1.0.0")

# In-memory storage for packages
packages = {}

# Request/Response model
class PackageInfo(BaseModel):
    apk: str
    versionCode: str
    autoUpdate: str

@app.get("/api/package/{packagename}")
def get_package(packagename: str):
    """
    Get package info by package name
    """
    if packagename not in packages:
        raise HTTPException(status_code=404, detail=f"Package '{packagename}' not found")
    
    return packages[packagename]

@app.post("/api/package/{packagename}")
def update_package(packagename: str, package_info: PackageInfo):
    """
    Create or update package info by package name
    """
    packages[packagename] = package_info.dict()
    return {
        "message": f"Package '{packagename}' updated successfully",
        "data": packages[packagename]
    }

@app.get("/api/packages")
def list_all_packages():
    """
    List all stored packages
    """
    return packages

@app.get("/")
def root():
    """
    Health check endpoint
    """
    return {
        "status": "ok",
        "message": "APK Server is running"
    }

if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
