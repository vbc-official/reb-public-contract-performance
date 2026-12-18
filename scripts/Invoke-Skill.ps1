<#
.SYNOPSIS
PowerShell runner for standalone skill repository reb-public-contract-performance.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/reb-public-contract-performance'
)

$ErrorActionPreference = 'Stop'
$SkillId = '344'
$SkillSlug = 'reb-public-contract-performance'
$RepoUrl = 'https://github.com/vbc-official/reb-public-contract-performance.git'

$RequiredInputs = @(
    @{ Field = 'Thông báo trúng thầu và dự thảo hợp đồng'; Detail = 'Giá trị hợp đồng, thời gian thực hiện, mức bảo đảm thực hiện hợp đồng (2%-10%) và mức tạm ứng quy định.' },
    @{ Field = 'Hạn mức bảo lãnh tại ngân hàng'; Detail = 'Hạn mức tín dụng bảo lãnh khả dụng của nhà thầu tại ngân hàng thương mại phát hành.' },
    @{ Field = 'Hồ sơ pháp lý dự án (đối với giải ngân vốn công)'; Detail = 'Quyết định phê duyệt dự án, kế hoạch vốn năm, quyết định phê duyệt kết quả lựa chọn nhà thầu và hợp đồng đã ký.' },
    @{ Field = 'Hồ sơ nghiệm thu khối lượng kỳ'; Detail = 'Bảng xác định giá trị khối lượng hoàn thành (Phụ lục 03a/04 Nghị định 99/2021), hóa đơn và giấy đề nghị thanh toán.' }
)
$Checklist = @(
    'Bảng theo dõi hiệu lực các loại Bảo lãnh (Dự thầu, Thực hiện HĐ, Tạm ứng, Bảo hành).',
    'Checklist hồ sơ kiểm soát chi và giải ngân tại Kho bạc Nhà nước theo Nghị định 99/2021/NĐ-CP.',
    'Bảng tính theo dõi lũy kế giải ngân và thu hồi tiền tạm ứng qua từng đợt IPC.',
    'Mẫu Công văn đề nghị giảm giá trị bảo lãnh tạm ứng và hoàn trả bảo lãnh thực hiện hợp đồng.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Quản lý bảo lãnh thực hiện hợp đồng, tạm ứng và giải ngân vốn đầu tư'
            Category = 'Bất động sản, Xây dựng & Đấu thầu'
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
