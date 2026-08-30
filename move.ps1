$base = "c:\Users\Admin\OneDrive\Documents\studenthub"

Write-Host "Backing up loose files in root..."
Get-ChildItem -Path "$base\*.html" -File | Move-Item -Destination "$base\backup_root_files" -Force
Get-ChildItem -Path "$base\*.css" -File | Move-Item -Destination "$base\backup_root_files" -Force
Get-ChildItem -Path "$base\*.js" -File | Move-Item -Destination "$base\backup_root_files" -Force

Write-Host "Moving CSS and JS to appropriate folders..."
Get-ChildItem -Path "$base\html\*.css" -File | Move-Item -Destination "$base\css" -Force
Get-ChildItem -Path "$base\html\*.js" -File | Move-Item -Destination "$base\js" -Force

Write-Host "Remove the home - Copy files if any"
Get-ChildItem -Path "$base\html\*Copy*" | Remove-Item -Force
Write-Host "Done"
