<#
.SYNOPSIS
PowerShell runner for standalone skill repository doc-press-kit-company-boilerplate.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/doc-press-kit-company-boilerplate'
)

$ErrorActionPreference = 'Stop'
$SkillId = '424'
$SkillSlug = 'doc-press-kit-company-boilerplate'
$RepoUrl = 'https://github.com/vbc-official/doc-press-kit-company-boilerplate.git'

$RequiredInputs = @(
    @{ Field = 'Company Facts & Metrics'; Detail = 'Legal/brand name, founding year, HQ location, leadership names, funding/customer stats (only verified figures).' },
    @{ Field = 'Product & Positioning'; Detail = 'What the company builds, who uses it, and key differentiators in plain language.' },
    @{ Field = 'Spokesperson Bios'; Detail = 'Names, titles,pronouns (if provided), and verified career highlights for 1-3 executives.' },
    @{ Field = 'Media Assets & Contact'; Detail = 'Asset links/filenames (SVG/PNG logos, screenshots) and press contact email.' }
)
$Checklist = @(
    'Modular 50-, 100-, and 200-word Company Boilerplates.',
    'Structured Company Fact Sheet with dated metrics and Press Contact.',
    'Third-person AP-style Executive Bios.',
    'Media Asset Inventory & Brand Usage Note, scrubbed of promotional superlatives.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Assembling Media Press Kits, Fact Sheets, and Company Boilerplates'
            Category = 'Technical & Business Writing'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
