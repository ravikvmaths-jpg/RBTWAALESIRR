# RBT WAALE SIR - NCERT Bulk PDF Downloader
# This script downloads NCERT Class 11 & 12 chapter-wise PDFs to serve them locally.

$baseDir = Join-Path $PSScriptRoot "downloads\ncert"
New-Item -ItemType Directory -Force -Path $baseDir | Out-Null

$books = @(
    # CLASS 11
    @{ Class = "11"; Subject = "Physics"; Part = "1"; Prefix = "leph1"; Chapters = 8 },
    @{ Class = "11"; Subject = "Physics"; Part = "2"; Prefix = "leph2"; Chapters = 7 },
    @{ Class = "11"; Subject = "Chemistry"; Part = "1"; Prefix = "lech1"; Chapters = 7 },
    @{ Class = "11"; Subject = "Chemistry"; Part = "2"; Prefix = "lech2"; Chapters = 7 },
    @{ Class = "11"; Subject = "Mathematics"; Part = "1"; Prefix = "lemh1"; Chapters = 16 },
    @{ Class = "11"; Subject = "Biology"; Part = "1"; Prefix = "leby1"; Chapters = 22 },

    # CLASS 12
    @{ Class = "12"; Subject = "Physics"; Part = "1"; Prefix = "keph1"; Chapters = 8 },
    @{ Class = "12"; Subject = "Physics"; Part = "2"; Prefix = "keph2"; Chapters = 6 },
    @{ Class = "12"; Subject = "Chemistry"; Part = "1"; Prefix = "kech1"; Chapters = 9 },
    @{ Class = "12"; Subject = "Chemistry"; Part = "2"; Prefix = "kech2"; Chapters = 7 },
    @{ Class = "12"; Subject = "Mathematics"; Part = "1"; Prefix = "kemh1"; Chapters = 6 },
    @{ Class = "12"; Subject = "Mathematics"; Part = "2"; Prefix = "kemh2"; Chapters = 7 },
    @{ Class = "12"; Subject = "Biology"; Part = "1"; Prefix = "keby1"; Chapters = 16 }
)

Write-Host "Starting bulk download of NCERT Books..." -ForegroundColor Green
Write-Host "Downloads will be saved in: $baseDir" -ForegroundColor Cyan

foreach ($book in $books) {
    $subjectFolder = Join-Path $baseDir ("Class_" + $book.Class + "\" + $book.Subject)
    New-Item -ItemType Directory -Force -Path $subjectFolder | Out-Null
    
    Write-Host "Downloading Class $($book.Class) $($book.Subject) (Part $($book.Part))..." -ForegroundColor Blue
    
    for ($i = 1; $i -le $book.Chapters; $i++) {
        $chNum = $i.ToString("00")
        $fileName = "$($book.Prefix)$chNum.pdf"
        $url = "https://ncert.nic.in/textbook/pdf/$fileName"
        
        # Format destination file name
        # If it's Part 2, adjust the chapter numbering for consistency
        $displayCh = $i
        if ($book.Subject -eq "Physics" -and $book.Class -eq "11" -and $book.Part -eq "2") { $displayCh = $i + 8 }
        if ($book.Subject -eq "Physics" -and $book.Class -eq "12" -and $book.Part -eq "2") { $displayCh = $i + 8 }
        if ($book.Subject -eq "Chemistry" -and $book.Class -eq "11" -and $book.Part -eq "2") { $displayCh = $i + 7 }
        if ($book.Subject -eq "Chemistry" -and $book.Class -eq "12" -and $book.Part -eq "2") { $displayCh = $i + 9 }
        if ($book.Subject -eq "Mathematics" -and $book.Class -eq "12" -and $book.Part -eq "2") { $displayCh = $i + 6 }

        $destFile = Join-Path $subjectFolder "Chapter_$displayCh.pdf"
        
        if (Test-Path $destFile) {
            Write-Host "  Chapter $displayCh already exists. Skipping." -ForegroundColor DarkGray
            continue
        }
        
        try {
            Write-Host "  Downloading Chapter $displayCh ($fileName)..." -NoNewline
            Invoke-WebRequest -Uri $url -OutFile $destFile -UserAgent "Mozilla/5.0" -TimeoutSec 15
            Write-Host " Success!" -ForegroundColor Green
            Start-Sleep -Milliseconds 250 # Politeness delay
        } catch {
            Write-Host " Failed! ($_)" -ForegroundColor Red
        }
    }
}

Write-Host "NCERT download script execution completed!" -ForegroundColor Green
