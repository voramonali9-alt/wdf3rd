$base = "c:\Users\Admin\OneDrive\Documents\studenthub"

# Create folders
New-Item -ItemType Directory -Force -Path "$base\css" | Out-Null
New-Item -ItemType Directory -Force -Path "$base\js" | Out-Null
New-Item -ItemType Directory -Force -Path "$base\html" | Out-Null
New-Item -ItemType Directory -Force -Path "$base\wireframes" | Out-Null
New-Item -ItemType Directory -Force -Path "$base\images" | Out-Null
New-Item -ItemType Directory -Force -Path "$base\backup_root_files" | Out-Null

# 1. Wireframes
Write-Host "Moving wireframes..."
Get-ChildItem -Path "$base\*.jpg" -File | Move-Item -Destination "$base\wireframes" -Force

# 2. Backup root html/css/js files to avoid confusion
Write-Host "Backing up loose files in root..."
Get-ChildItem -Path "$base\*.html" -File | Move-Item -Destination "$base\backup_root_files" -Force
Get-ChildItem -Path "$base\*.css" -File | Move-Item -Destination "$base\backup_root_files" -Force
Get-ChildItem -Path "$base\*.js" -File | Move-Item -Destination "$base\backup_root_files" -Force

# 3. Move CSS and JS from html/ to their respective folders
Write-Host "Moving CSS and JS to appropriate folders..."
Get-ChildItem -Path "$base\html\*.css" -File | Move-Item -Destination "$base\css" -Force
Get-ChildItem -Path "$base\html\*.js" -File | Move-Item -Destination "$base\js" -Force

# 4. Remove the "home - Copy" files if any
Get-ChildItem -Path "$base\html\*Copy*" | Remove-Item -Force

# 5. Update HTML files in html/ folder
Write-Host "Updating HTML links..."
$htmlFiles = Get-ChildItem -Path "$base\html\*.html"
foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw

    # Uncomment stylesheets if they were commented
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, '<!--\s*(<link rel="stylesheet" href="[^"]+">)\s*-->', '$1')

    # Update CSS links
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, 'href="([^/\\"]+\.css)"', 'href="../css/$1"')

    # Update JS links
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, 'src="([^/\\"]+\.js)"', 'src="../js/$1"')

    # Update absolute image links to relative
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, 'src="C:\\Users\\Admin\\OneDrive\\Documents\\studenthub\\images\\([^"]+)"', 'src="../images/$1"')
    
    # Update relative image links (if they were images/...)
    $content = [System.Text.RegularExpressions.Regex]::Replace($content, 'src="images/([^"]+)"', 'src="../images/$1"')

    Set-Content -Path $file.FullName -Value $content
}

Write-Host "Done organizing!"
