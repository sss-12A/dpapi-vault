$ErrorActionPreference = 'Stop'
$modulePath = Join-Path (Split-Path -Parent $PSScriptRoot) 'DpapiVault.psm1'
Import-Module $modulePath -Force

$sample = "token-`"quoted`"`nsecond-line-123"
$cipher = Protect-Text -Text $sample

if (-not $cipher) { throw 'Protect-Text returned no ciphertext.' }
if ($cipher -eq $sample) { throw 'Ciphertext must differ from plaintext.' }
if ($cipher -match [regex]::Escape($sample)) { throw 'Ciphertext contains plaintext.' }

$roundTrip = Unprotect-Text -CipherText $cipher
if ($roundTrip -cne $sample) { throw 'Round-trip text did not match exactly.' }

$pipelineCipher = $sample | Protect-Text
if (($pipelineCipher | Unprotect-Text) -cne $sample) { throw 'Pipeline round trip failed.' }

Write-Host 'DpapiVault smoke test passed.'
