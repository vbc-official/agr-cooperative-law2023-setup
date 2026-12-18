#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="380"
SKILL_SLUG="agr-cooperative-law2023-setup"
REPO_URL="https://github.com/vbc-official/agr-cooperative-law2023-setup.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông tin sáng lập viên & thành viên" "Danh sách tối thiểu 05 thành viên chính thức (cá nhân hoặc pháp nhân), phân loại thành viên chính thức, thành viên liên kết góp vốn và không góp vốn."
  printf '  - %s: %s\n' "Tên, trụ sở & ngành nghề" "Tên dự kiến của HTX, địa chỉ trụ sở chính, mã ngành nghề kinh doanh theo VSIC 2018."
  printf '  - %s: %s\n' "Vốn điều lệ & tỷ lệ góp vốn" "Tổng vốn điều lệ dự kiến, phần vốn góp của từng thành viên và thời hạn góp đủ vốn (tối đa 06 tháng kể từ ngày cấp Giấy chứng nhận ĐKHTX)."
  printf '  - %s: %s\n' "Mô hình quản trị dự kiến" "Lựa chọn Tổ chức quản trị đầy đủ (Hội đồng quản trị, Giám đốc, Ban kiểm soát) hoặc Tổ chức quản trị rút gọn (Giám đốc và Kiểm soát viên)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ Điều lệ Hợp tác xã chuẩn hóa theo Luật Hợp tác xã 2023"
  printf '%s\n' "2. [ ] Kịch bản, Biên bản và Nghị quyết Hội nghị thành lập Hợp tác xã"
  printf '%s\n' "3. [ ] Phương án sản xuất kinh doanh và Danh sách thành viên phân loại theo tỷ lệ vốn góp"
  printf '%s\n' "4. [ ] Checklist hồ sơ nộp đăng ký HTX theo Thông tư 09/2024/TT-BKHĐT và việc cần làm sau cấp phép"
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
