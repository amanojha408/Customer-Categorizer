# Customer Categorizer Setup Script for Windows PowerShell

Write-Host "============================================" -ForegroundColor Green
Write-Host "Customer Categorizer - Complete Setup" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green

# Check if conda is installed
Write-Host "`n[1] Checking Conda Installation..." -ForegroundColor Yellow
try {
    conda --version
} catch {
    Write-Host "Conda not found! Please install Conda first." -ForegroundColor Red
    exit
}

# Create conda environment
Write-Host "`n[2] Creating Conda Environment..." -ForegroundColor Yellow
conda create --prefix venv python=3.7 -y

# Activate environment
Write-Host "`n[3] Activating Environment..." -ForegroundColor Yellow
conda activate venv

# Install requirements
Write-Host "`n[4] Installing Dependencies..." -ForegroundColor Yellow
pip install -r requirements.txt

# Verify .env file
Write-Host "`n[5] Checking .env File..." -ForegroundColor Yellow
if (Test-Path ".env") {
    Write-Host ".env file found! Make sure to update it with your MongoDB and AWS credentials." -ForegroundColor Green
} else {
    Write-Host ".env file not found!" -ForegroundColor Red
}

Write-Host "`n============================================" -ForegroundColor Green
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host "`nNext Steps:" -ForegroundColor Cyan
Write-Host "1. Update .env with your MongoDB Atlas connection string"
Write-Host "2. Build Docker image: docker build -t customer-categorizer ."
Write-Host "3. Run Docker container: docker run -p 8000:8000 --env-file .env customer-categorizer"
Write-Host "4. Visit: http://localhost:8000"
