$base = "c:\Users\Admin\OneDrive\Documents\studenthub"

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

Write-Host "Done updating HTML!"
