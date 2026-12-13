<#
.SYNOPSIS
Test whether a domain is a shared-hosting suffix.

.DESCRIPTION
A shared-hosting suffix is a zone where unrelated customers or users own
subdomains, such as amazonaws.com, github.io, or r2.cloudflarestorage.com.
Deriving a wildcard parent for such a zone would block every tenant, not the
one the source named. Derived-wildcard recovery refuses these parents; this
helper centralizes the list so the guard is consistent across adapters.

.PARAMETER Domain
The candidate parent domain, without a leading wildcard.

.OUTPUTS
System.Boolean.
#>
function Test-SharedHostingSuffix {
    [CmdletBinding()]
    [OutputType([bool])]
    param(
        [Parameter(Mandatory)]
        [ValidateNotNullOrEmpty()]
        [string]$Domain
    )

    $sharedHostingSuffixes = @(
        'amazonaws.com'
        'cloudfront.net'
        'azurewebsites.net'
        'azurestaticapps.net'
        'azureedge.net'
        'blob.core.windows.net'
        'cloudapp.azure.com'
        'cloudapp.net'
        'r2.cloudflarestorage.com'
        'digitaloceanspaces.com'
        'wasabisys.com'
        'backblazeb2.com'
        'linodeobjects.com'
        'oraclecloud.com'
        'herokuapp.com'
        'appspot.com'
        'github.io'
        'gitlab.io'
        'pages.dev'
        'workers.dev'
        'netlify.app'
        'vercel.app'
        'firebaseapp.com'
        'web.app'
        'sharepoint.com'
    )

    $normalized = $Domain.Trim().TrimEnd('.').ToLowerInvariant()
    foreach ($suffix in $sharedHostingSuffixes) {
        if ($normalized -eq $suffix -or
            $normalized.EndsWith('.' + $suffix, [System.StringComparison]::Ordinal)) {
            return $true
        }
    }

    return $false
}
