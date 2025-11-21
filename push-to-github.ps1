# PowerShell script to push Holy Unblocker to GitHub
# Run this script after installing Git and creating a GitHub repository

param(
    [Parameter(Mandatory=$true)]
    [string]$GitHubUsername,
    
    [Parameter(Mandatory=$true)]
    [string]$RepositoryName
)

Write-Host "=== Pushing Holy Unblocker to GitHub ===" -ForegroundColor Green
Write-Host ""

# Check if git is installed
try {
    $gitVersion = git --version
    Write-Host "Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Git is not installed!" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Or use GitHub Desktop: https://desktop.github.com/" -ForegroundColor Yellow
    exit 1
}

# Navigate to project directory
$projectDir = $PSScriptRoot
Set-Location $projectDir
Write-Host "Current directory: $projectDir" -ForegroundColor Cyan

# Initialize git if needed
if (-not (Test-Path ".git")) {
    Write-Host "Initializing git repository..." -ForegroundColor Yellow
    git init
    git branch -M main
}

# Add all files
Write-Host "Adding files to git..." -ForegroundColor Yellow
git add .

# Check if there are changes to commit
$status = git status --porcelain
if ($status) {
    Write-Host "Committing changes..." -ForegroundColor Yellow
    git commit -m "Initial commit - Holy Unblocker with Railway configuration"
} else {
    Write-Host "No changes to commit." -ForegroundColor Yellow
}

# Set remote origin
$remoteUrl = "https://github.com/$GitHubUsername/$RepositoryName.git"
Write-Host "Setting remote origin to: $remoteUrl" -ForegroundColor Yellow
git remote remove origin 2>$null
git remote add origin $remoteUrl

# Push to GitHub
Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
Write-Host "You may be prompted for your GitHub credentials." -ForegroundColor Cyan
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "=== SUCCESS! ===" -ForegroundColor Green
    Write-Host "Your code has been pushed to: https://github.com/$GitHubUsername/$RepositoryName" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps:" -ForegroundColor Cyan
    Write-Host "1. Go to https://railway.app" -ForegroundColor White
    Write-Host "2. New Project -> Deploy from GitHub repo" -ForegroundColor White
    Write-Host "3. Select your repository: $RepositoryName" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "=== ERROR ===" -ForegroundColor Red
    Write-Host "Failed to push to GitHub. Common issues:" -ForegroundColor Yellow
    Write-Host "- Repository doesn't exist yet (create it on GitHub first)" -ForegroundColor White
    Write-Host "- Authentication failed (use GitHub Desktop or set up SSH keys)" -ForegroundColor White
    Write-Host "- Wrong repository name or username" -ForegroundColor White
}

