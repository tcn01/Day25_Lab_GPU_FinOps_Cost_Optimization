# GPU FinOps Lab - Windows PowerShell Runner
# Usage: .\run-windows.ps1 start

param (
    [Parameter(Mandatory=$false)]
    [ValidateSet("start", "stop", "status", "logs", "test")]
    [string]$Action = "start"
)

$PROJECT_DIR = Get-Location

function Print-Step($msg) { Write-Host "`n[STEP] $msg" -ForegroundColor Green }
function Print-Info($msg) { Write-Host "[INFO] $msg" -ForegroundColor Yellow }
function Print-Error($msg) { Write-Host "[ERROR] $msg" -ForegroundColor Red }

switch ($Action) {
    "start" {
        Print-Step "1/3 - Checking Docker..."
        if (!(docker info 2>$null)) {
            Print-Error "Docker is not running. Please start Docker Desktop first."
            return
        }
        Write-Host "  Docker is running"

        Print-Step "2/3 - Building and starting services..."
        docker compose up --build -d

        Print-Step "3/3 - Waiting for services to be healthy..."
        Start-Sleep -Seconds 5
        
        Write-Host "`n=========================================="
        Write-Host " ALL SERVICES RUNNING (Windows Mode)" -ForegroundColor Green
        Write-Host "=========================================="
        Write-Host "  Gateway:          http://localhost:8000"
        Write-Host ""
        Write-Host "Note: To use with Kaggle, please use WSL2 to run './run-linux.sh tunnel'"
        Write-Host "or install cloudflared for Windows manually."
    }

    "stop" {
        Print-Step "Stopping services..."
        docker compose down
        Write-Host "  All stopped." -ForegroundColor Green
    }

    "status" {
        Write-Host "=== Docker Services ==="
        docker compose ps
    }

    "logs" {
        docker compose logs -f --tail=50
    }

    "test" {
        Print-Step "Testing all endpoints..."
        $endpoints = @(
            "GET /",
            "GET /cluster/nodes",
            "GET /cluster/metrics",
            "GET /billing/pricing",
            "GET /spot/pricing",
            "GET /autoscaler/policy",
            "GET /cost/dashboard"
        )

        foreach ($ep in $endpoints) {
            $path = $ep.Split(" ")[1]
            try {
                $resp = Invoke-WebRequest -Uri "http://localhost:8000$path" -UseBasicParsing -ErrorAction Ignore
                if ($resp.StatusCode -eq 200) {
                    Write-Host "  [OK] $ep" -ForegroundColor Green
                } else {
                    Write-Host "  [FAIL:$($resp.StatusCode)] $ep" -ForegroundColor Red
                }
            } catch {
                Write-Host "  [FAIL:Error] $ep" -ForegroundColor Red
            }
        }
    }
}
