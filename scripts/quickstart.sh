#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="344"
SKILL_SLUG="reb-public-contract-performance"
REPO_URL="https://github.com/vbc-official/reb-public-contract-performance.git"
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
  printf '  - %s: %s\n' "Thông báo trúng thầu và dự thảo hợp đồng" "Giá trị hợp đồng, thời gian thực hiện, mức bảo đảm thực hiện hợp đồng (2%-10%) và mức tạm ứng quy định."
  printf '  - %s: %s\n' "Hạn mức bảo lãnh tại ngân hàng" "Hạn mức tín dụng bảo lãnh khả dụng của nhà thầu tại ngân hàng thương mại phát hành."
  printf '  - %s: %s\n' "Hồ sơ pháp lý dự án (đối với giải ngân vốn công)" "Quyết định phê duyệt dự án, kế hoạch vốn năm, quyết định phê duyệt kết quả lựa chọn nhà thầu và hợp đồng đã ký."
  printf '  - %s: %s\n' "Hồ sơ nghiệm thu khối lượng kỳ" "Bảng xác định giá trị khối lượng hoàn thành (Phụ lục 03a/04 Nghị định 99/2021), hóa đơn và giấy đề nghị thanh toán."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng theo dõi hiệu lực các loại Bảo lãnh (Dự thầu, Thực hiện HĐ, Tạm ứng, Bảo hành)."
  printf '%s\n' "2. [ ] Checklist hồ sơ kiểm soát chi và giải ngân tại Kho bạc Nhà nước theo Nghị định 99/2021/NĐ-CP."
  printf '%s\n' "3. [ ] Bảng tính theo dõi lũy kế giải ngân và thu hồi tiền tạm ứng qua từng đợt IPC."
  printf '%s\n' "4. [ ] Mẫu Công văn đề nghị giảm giá trị bảo lãnh tạm ứng và hoàn trả bảo lãnh thực hiện hợp đồng."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Hoàn thiện và ký kết hợp đồng sau trúng thầu"
  printf '   - %s\n' "Thực hiện thương thảo/hoàn thiện hợp đồng đúng nội dung E-HSDT và E-HSMT (không thay đổi đơn giá đã trúng thầu)."
  printf '   - %s\n' "Phát hành và nộp Bảo đảm thực hiện hợp đồng cho Chủ đầu tư trước thời điểm hợp đồng có hiệu lực (hoặc theo thời hạn quy định trong thư chấp thuận)."
  printf '%s\n' "2. Phát hành Bảo lãnh tiền tạm ứng và thu hồi bảo lãnh dự thầu"
  printf '   - %s\n' "Nộp Bảo lãnh tiền tạm ứng có giá trị tương đương số tiền tạm ứng (nếu hợp đồng quy định tạm ứng > 1 tỷ đồng hoặc theo quy định hợp đồng) trước khi Chủ đầu tư chuyển tiền."
  printf '   - %s\n' "Yêu cầu Bên mời thầu giải tỏa/hoàn trả Bảo lãnh dự thầu ngay sau khi đã nộp Bảo lãnh thực hiện hợp đồng và ký hợp đồng."
  printf '%s\n' "3. Kiểm soát hồ sơ giải ngân tại Kho bạc Nhà nước (KBNN)"
  printf '   - %s\n' "Chuẩn bị bộ hồ sơ kiểm soát chi theo Nghị định 99/2021/NĐ-CP: Giấy đề nghị thanh toán vốn, Chứng từ chuyển tiền, Bảng xác định giá trị khối lượng hoàn thành theo hợp đồng."
  printf '   - %s\n' "Theo dõi tiến độ giải ngân kế hoạch vốn năm (đặc biệt lưu ý thời hạn giải ngân trước 31/01 năm sau để tránh bị hủy dự toán)."
  printf '%s\n' "4. Theo dõi thu hồi tạm ứng và giảm dần giá trị bảo lãnh"
  printf '   - %s\n' "Đảm bảo tỷ lệ thu hồi tạm ứng qua từng đợt thanh toán đúng công thức hợp đồng để thu hồi hết 100% tạm ứng khi giá trị thanh toán đạt mốc quy định (thường là 80% giá trị hợp đồng)."
  printf '   - %s\n' "Làm văn bản đề nghị giảm giá trị Bảo lãnh tiền tạm ứng tương ứng với phần tạm ứng đã thu hồi."
  printf '%s\n' "5. Gia hạn bảo lãnh kịp thời và giải tỏa khi hoàn thành hợp đồng"
  printf '   - %s\n' "Thiết lập cảnh báo trước 30 ngày khi Bảo lãnh thực hiện hợp đồng hoặc Bảo lãnh tạm ứng sắp hết hạn; nếu hợp đồng chưa xong phải gia hạn ngay."
  printf '   - %s\n' "Chuyển tiếp sang Bảo lãnh bảo hành (thường 3%-5%) để giải tỏa Bảo lãnh thực hiện hợp đồng sau khi ký Biên bản nghiệm thu bàn giao."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Mức Bảo đảm thực hiện hợp đồng (Luật Đấu thầu 2023): Từ 2% đến 10% giá hợp đồng tùy theo quy mô và tính chất gói thầu."
  printf '  * %s\n' "Thu hồi tiền tạm ứng (Nghị định 37/2015 & 99/2021): Tiền tạm ứng phải được thu hồi dần qua các lần thanh toán khối lượng hoàn thành và thu hồi hết khi tổng giá trị thanh toán đạt 80% giá trị hợp đồng."
  printf '  * %s\n' "Hiệu lực của Bảo đảm thực hiện hợp đồng phải kéo dài cho đến khi công trình được nghiệm thu bàn giao và chuyển sang nghĩa vụ bảo hành (nếu có)."
    ;;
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
