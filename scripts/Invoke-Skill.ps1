<#
.SYNOPSIS
PowerShell runner for standalone skill repository agr-cooperative-law2023-setup.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/agr-cooperative-law2023-setup'
)

$ErrorActionPreference = 'Stop'
$SkillId = '380'
$SkillSlug = 'agr-cooperative-law2023-setup'
$RepoUrl = 'https://github.com/vbc-official/agr-cooperative-law2023-setup.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin sáng lập viên & thành viên'; Detail = 'Danh sách tối thiểu 05 thành viên chính thức (cá nhân hoặc pháp nhân), phân loại thành viên chính thức, thành viên liên kết góp vốn và không góp vốn.' },
    @{ Field = 'Tên, trụ sở & ngành nghề'; Detail = 'Tên dự kiến của HTX, địa chỉ trụ sở chính, mã ngành nghề kinh doanh theo VSIC 2018.' },
    @{ Field = 'Vốn điều lệ & tỷ lệ góp vốn'; Detail = 'Tổng vốn điều lệ dự kiến, phần vốn góp của từng thành viên và thời hạn góp đủ vốn (tối đa 06 tháng kể từ ngày cấp Giấy chứng nhận ĐKHTX).' },
    @{ Field = 'Mô hình quản trị dự kiến'; Detail = 'Lựa chọn Tổ chức quản trị đầy đủ (Hội đồng quản trị, Giám đốc, Ban kiểm soát) hoặc Tổ chức quản trị rút gọn (Giám đốc và Kiểm soát viên).' }
)
$Checklist = @(
    'Bộ Điều lệ Hợp tác xã chuẩn hóa theo Luật Hợp tác xã 2023',
    'Kịch bản, Biên bản và Nghị quyết Hội nghị thành lập Hợp tác xã',
    'Phương án sản xuất kinh doanh và Danh sách thành viên phân loại theo tỷ lệ vốn góp',
    'Checklist hồ sơ nộp đăng ký HTX theo Thông tư 09/2024/TT-BKHĐT và việc cần làm sau cấp phép'
)

$WorkflowSteps = @(
    @{ Step = 'Chuẩn bị Đề án thành lập và phân loại thành viên theo Luật 2023'; Actions = @('Xác định đủ tối thiểu 05 thành viên chính thức (giảm so với mức 07 của Luật 2012) và rà soát tư cách thành viên liên kết góp vốn/không góp vốn nếu có.', 'Lựa chọn mô hình quản trị phù hợp quy mô: quản trị rút gọn (nếu HTX quy mô siêu nhỏ/nhỏ dưới ngưỡng luật định) hoặc quản trị đầy đủ.') },
    @{ Step = 'Soạn thảo Điều lệ Hợp tác xã và Phương án sản xuất kinh doanh'; Actions = @('Soạn Điều lệ HTX bám sát các nội dung bắt buộc tại Điều 24 Luật HTX 2023: tỷ lệ cung ứng dịch vụ ra bên ngoài tối đa, tỷ lệ trích lập Quỹ chung không chia, cơ chế phân phối thu nhập theo mức độ sử dụng sản phẩm dịch vụ và theo vốn góp.', 'Lập Phương án sản xuất kinh doanh khả thi (thị trường đầu ra, chi phí, doanh thu, nguồn vốn và phân công nhiệm vụ).') },
    @{ Step = 'Tổ chức Hội nghị thành lập Hợp tác xã'; Actions = @('Triệu tập toàn bộ sáng lập viên họp thông qua Điều lệ, Phương án SXKD, bầu Hội đồng quản trị (hoặc Giám đốc), Chủ tịch HĐQT và Ban kiểm soát/Kiểm soát viên.', 'Lập Biên bản Hội nghị thành lập và Nghị quyết thông qua các nội dung với chữ ký xác nhận của các sáng lập viên tham gia.') },
    @{ Step = 'Nộp hồ sơ đăng ký Hợp tác xã tại cơ quan đăng ký kinh doanh'; Actions = @('Chuẩn bị bộ hồ sơ theo Thông tư 09/2024/TT-BKHĐT (Giấy đề nghị đăng ký, Điều lệ, Nghị quyết thành lập, Danh sách thành viên, Danh sách người đại diện theo pháp luật).', 'Nộp hồ sơ trực tiếp hoặc qua Cổng thông tin quốc gia về đăng ký HTX (Phòng Tài chính - Kế hoạch cấp huyện) để nhận Giấy chứng nhận đăng ký HTX kèm Mã số thuế.') },
    @{ Step = 'Hoàn tất thủ tục sau thành lập'; Actions = @('Khắc con dấu pháp nhân, mở tài khoản ngân hàng, đăng ký chữ ký số, nộp hồ sơ khai thuế ban đầu và thông báo phát hành hóa đơn điện tử.', 'Thu đủ vốn góp điều lệ trong vòng 06 tháng kể từ ngày được cấp phép và cấp Giấy chứng nhận phần vốn góp cho từng thành viên.') }
)
$Rules = @(
    'Số lượng thành viên tối thiểu thành lập HTX theo Luật 2023 là 05 thành viên chính thức (Liên hiệp HTX là 03 HTX thành viên).',
    'Giới hạn tỷ lệ vốn góp: Phần vốn góp của một thành viên chính thức không vượt quá 30% vốn điều lệ của HTX (tổng vốn góp của các thành viên liên kết góp vốn cũng không vượt quá 30% vốn điều lệ).',
    'Quỹ chung không chia: Luật HTX 2023 quy định tỷ lệ trích lập tối thiểu vào Quỹ chung không chia từ thu nhập hàng năm (tối thiểu 5% đối với HTX, hoặc cao hơn theo Điều lệ) để bảo toàn tài sản chung.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Thành lập và tổ chức đại hội Hợp tác xã theo Luật Hợp tác xã 2023'
            Category = 'Nông nghiệp, OCOP, HTX & ESG Xanh'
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
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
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
