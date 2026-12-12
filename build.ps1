<#
.SYNOPSIS
Gets VODKA's source from its own repository, adds the vi-tweaks patches, and builds it.
.PARAMETER Source
Where to get VODKA from. A local clone works too.
.PARAMETER NoBuild
Stops once the patched source is ready in src.
.PARAMETER Fast
Builds much quicker. The result runs a little slower.
#>
[CmdletBinding()]
param([string]$Source = 'https://github.com/skuza-oss/vodka.git', [switch]$NoBuild, [switch]$Fast)
$ErrorActionPreference = 'Stop'
$tag = 'v0.6.1'
# The exact commit the patches were made for, so a moved tag is noticed.
$commit = 'a3afc7a9efc494d1eb05b530003071f0ca55211d'
$src = Join-Path $PSScriptRoot 'src'
function Invoke-Git { & git @args; if ($LASTEXITCODE -ne 0) { throw "git $($args[0]) failed." } }

if (Test-Path -LiteralPath $src) { throw "$src already exists. Move or delete it first; nothing in it was changed." }
Invoke-Git clone --quiet --depth 1 --branch $tag -c core.autocrlf=false -c advice.detachedHead=false $Source $src
$got = (& git -C $src rev-parse HEAD).Trim()
if ($got -ne $commit) { throw "VODKA $tag is now $got instead of $commit, so the patches were not applied." }
Invoke-Git -C $src switch --quiet -c vi-tweaks
$patches = Get-ChildItem -LiteralPath (Join-Path $PSScriptRoot 'patches') -Filter *.patch | Sort-Object Name
Invoke-Git -C $src -c user.name=vi-tweaks -c user.email=vi-tweaks@localhost am --quiet --keep-cr $patches.FullName
Write-Host "Patched source is ready in $src"
if (-not $NoBuild) { & (Join-Path $src 'scripts\build-vi-tweaks.ps1') -Fast:$Fast }
