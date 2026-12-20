Set-StrictMode -Version Latest

function Protect-Text {
    <#
    .SYNOPSIS
    Encrypts non-empty text for the current Windows user.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateNotNullOrEmpty()]
        [string]$Text
    )

    process {
        $secure = ConvertTo-SecureString -String $Text -AsPlainText -Force
        ConvertFrom-SecureString -SecureString $secure
    }
}

function Unprotect-Text {
    <#
    .SYNOPSIS
    Decrypts a string produced by Protect-Text for the current Windows user.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory, ValueFromPipeline)]
        [ValidateNotNullOrEmpty()]
        [string]$CipherText
    )

    process {
        $secure = ConvertTo-SecureString -String $CipherText
        $ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
        try {
            [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr)
        }
        finally {
            [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr)
        }
    }
}

Export-ModuleMember -Function Protect-Text, Unprotect-Text
