$directory = Read-Host 'Enter Path to search for duplicate files' 

#Test whether path exists 
if (Test-Path $directory) { 
$duplicateFiles = Get-ChildItem $directory -File -Recurse -ErrorAction SilentlyContinue | Get-FileHash | Group-Object -Property Hash | Where-Object Count -GT 1


} 

# Test whether duplicate files found 
if ($duplicateFiles.Count -lt 1) { 
    Write-Warning 'No duplicate files found.' 

} 

else { 
       Write-Warning 'duplicate files found:'
       foreach($fileGroup in $duplicateFiles) { 
         $fileGroup.Group | Select-Object - Property Path 
       } 
}
