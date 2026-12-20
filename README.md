# DpapiVault

A tiny PowerShell module for keeping local automation secrets out of plaintext files on Windows.

`Protect-Text` encrypts a string with the Windows Data Protection API (DPAPI), scoped to the current Windows user. `Unprotect-Text` decrypts it again on the same account.

## Usage

```powershell
Import-Module ./DpapiVault.psm1

$cipher = Protect-Text 'your-secret-value'
$cipher | Set-Content -Encoding ASCII ./secret.dpapi

$cipher = Get-Content -Raw ./secret.dpapi
Unprotect-Text $cipher
```

Or through the pipeline:

```powershell
'your-secret-value' | Protect-Text | Set-Content -Encoding ASCII ./secret.dpapi
Get-Content -Raw ./secret.dpapi | Unprotect-Text
```

## What this protects against

DPAPI ties the ciphertext to the Windows user account that encrypted it. Copying the file to another account or machine will not reveal the secret. This helps when an API token or password must be stored for a local script.

## Limits

- Not a replacement for a dedicated password manager.
- Does not protect against malware running as the same Windows user.
- Do not commit encrypted secrets, logs, or screenshots to source control.
- Treat the ciphertext as sensitive; restrict access to the file with NTFS permissions.

## Requirements

- Windows
- Windows PowerShell 5.1 or PowerShell 7 on Windows

## Test

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File ./tests/smoke.ps1
```
