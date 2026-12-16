param([string]$SourceModel)

$ErrorActionPreference = 'Stop'
$sourceHash = '72F9972D36A9E606785DAC9B6F0CE11F07745CF012B2F9229AC3934CAD9E87B0'
$samplerHash = 'DCE1DFFD40D329CB13D9397343A95499F048B0882A629F7B9C8814DC7142F23B'
$destination = Join-Path $PSScriptRoot '16nm_HP.pm'
if (Test-Path -LiteralPath $destination) {
    if ((Get-FileHash -LiteralPath $destination).Hash -ne $samplerHash) {
        throw 'Move the existing sampler model aside so it can be inspected before replacing it.'
    }
    Write-Output "Verified $destination"
    return
}

$download = $null
try {
    if (!$SourceModel) {
        $download = New-TemporaryFile
        $SourceModel = $download.FullName
        $uri = 'https://raw.githubusercontent.com/CMU-SAFARI/CROW/master/SPICESim/PTM_transistors/HP/16nm_HP.pm'
        Invoke-WebRequest -UseBasicParsing -Uri $uri -OutFile $SourceModel
    }
    $inputPath = (Resolve-Path -LiteralPath $SourceModel).Path
    $inputHash = (Get-FileHash -LiteralPath $inputPath).Hash
    if ($inputHash -eq $samplerHash) {
        Copy-Item -LiteralPath $inputPath -Destination $destination
    } elseif ($inputHash -eq $sourceHash) {
        $card = [IO.File]::ReadAllText($inputPath)
        $card = $card -replace '(?im)^(\.model[ \t]+)(nmos|pmos)([ \t]+)', '${1}${2}16${3}'
        $newline = [string][char]13 + [char]10
        $card = $card.Replace($newline, [string][char]10).Replace([string][char]10, $newline)
        $bytes = [Text.Encoding]::ASCII.GetBytes($card)
        $sha256 = [Security.Cryptography.SHA256]::Create()
        try {
            $convertedHash = [BitConverter]::ToString($sha256.ComputeHash($bytes)).Replace('-', '')
        } finally {
            $sha256.Dispose()
        }
        if ($convertedHash -ne $samplerHash) {
            throw 'The converted card does not match the measured sampler model.'
        }
        [IO.File]::WriteAllBytes($destination, $bytes)
    } else {
        throw 'The model does not match either the CROW card or the verified sampler card.'
    }
    Write-Output "Verified $destination"
} finally {
    if ($download) {
        Remove-Item -LiteralPath $download.FullName
    }
}
