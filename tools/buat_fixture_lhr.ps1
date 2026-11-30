# tools\buat_fixture_lhr.ps1
# Mengubah CSV LHR survei menjadi fixture JSON untuk tes.
# CSV harus memakai pemisah titik koma dan kolom: kode;lhr_awal
# Contoh isi:
#   kode;lhr_awal
#   1;120
#   7C1;4
#
# Jalankan dari folder kalkulator_overlay:
#   .\tools\buat_fixture_lhr.ps1 -Sumber "data_lokal\lhr_survei.csv" -TahunSurvei 2025 `
#       -JenisPekerjaan pn -KategoriPertumbuhan "Kolektor rural" -JumlahLajurPerArah 2

param(
    [Parameter(Mandatory = $true)] [string] $Sumber,
    [Parameter(Mandatory = $true)] [int] $TahunSurvei,
    [Parameter(Mandatory = $true)] [ValidateSet('pb', 'pn', 'pm')] [string] $JenisPekerjaan,
    [Parameter(Mandatory = $true)] [string] $KategoriPertumbuhan,
    [Parameter(Mandatory = $true)] [ValidateRange(1, 4)] [int] $JumlahLajurPerArah,
    [string] $Tujuan = 'test\fixtures\lhr_survei.json'
)

if (-not (Test-Path $Sumber)) {
    Write-Error "File tidak ditemukan: $Sumber"
    exit 1
}

$baris = Import-Csv -Path $Sumber -Delimiter ';'
$lhr = [ordered]@{}

foreach ($b in $baris) {
    $kode = ([string]$b.kode).Trim()
    if ([string]::IsNullOrWhiteSpace($kode)) { continue }

    $angka = 0
    $teksAngka = ([string]$b.lhr_awal).Trim()
    if (-not [int]::TryParse($teksAngka, [ref]$angka) -or $angka -lt 0) {
        Write-Error "LHR tidak valid untuk kode ${kode}: '$teksAngka' (harus bilangan bulat, 0 atau lebih)"
        exit 1
    }
    if ($lhr.Contains($kode)) {
        Write-Error "Kode ganda di CSV: $kode"
        exit 1
    }
    $lhr[$kode] = $angka
}

if ($lhr.Count -eq 0) {
    Write-Error "Tidak ada baris data di $Sumber"
    exit 1
}

$objek = [ordered]@{
    versi                = 'lhr_survei_v1'
    sumber_file          = (Split-Path $Sumber -Leaf)
    tahun_survei         = $TahunSurvei
    jenis_pekerjaan      = $JenisPekerjaan
    kategori_pertumbuhan = $KategoriPertumbuhan
    jumlah_lajur_per_arah = $JumlahLajurPerArah
    lhr_awal             = $lhr
}

$json = $objek | ConvertTo-Json -Depth 5
$folder = Split-Path $Tujuan -Parent
if ($folder) { New-Item -ItemType Directory -Force -Path $folder | Out-Null }

# UTF-8 tanpa BOM. Set-Content di PowerShell 5 menulis BOM, dan jsonDecode di Dart akan gagal.
$path = Join-Path (Get-Location) $Tujuan
[System.IO.File]::WriteAllText($path, $json, (New-Object System.Text.UTF8Encoding $false))

Write-Host "Fixture ditulis: $Tujuan ($($lhr.Count) kode)"