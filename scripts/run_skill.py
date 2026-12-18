#!/usr/bin/env python3
"""Python runner and input validator for reb-public-contract-performance."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "344",
  "slug": "reb-public-contract-performance",
  "title": "Quản lý bảo lãnh thực hiện hợp đồng, tạm ứng và giải ngân vốn đầu tư",
  "description": "Hướng dẫn thủ tục hoàn thiện hợp đồng sau trúng thầu, phát hành Bảo lãnh thực hiện hợp đồng, Bảo lãnh tiền tạm ứng và quản lý quy trình thanh toán, giải ngân vốn đầu tư công/vốn doanh nghiệp nhà nước tại Kho bạc Nhà nước.",
  "category": "Bất động sản, Xây dựng & Đấu thầu",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông báo trúng thầu và dự thảo hợp đồng",
      "detail": "Giá trị hợp đồng, thời gian thực hiện, mức bảo đảm thực hiện hợp đồng (2%-10%) và mức tạm ứng quy định."
    },
    {
      "field": "Hạn mức bảo lãnh tại ngân hàng",
      "detail": "Hạn mức tín dụng bảo lãnh khả dụng của nhà thầu tại ngân hàng thương mại phát hành."
    },
    {
      "field": "Hồ sơ pháp lý dự án (đối với giải ngân vốn công)",
      "detail": "Quyết định phê duyệt dự án, kế hoạch vốn năm, quyết định phê duyệt kết quả lựa chọn nhà thầu và hợp đồng đã ký."
    },
    {
      "field": "Hồ sơ nghiệm thu khối lượng kỳ",
      "detail": "Bảng xác định giá trị khối lượng hoàn thành (Phụ lục 03a/04 Nghị định 99/2021), hóa đơn và giấy đề nghị thanh toán."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Hoàn thiện và ký kết hợp đồng sau trúng thầu",
      "actions": [
        "Thực hiện thương thảo/hoàn thiện hợp đồng đúng nội dung E-HSDT và E-HSMT (không thay đổi đơn giá đã trúng thầu).",
        "Phát hành và nộp Bảo đảm thực hiện hợp đồng cho Chủ đầu tư trước thời điểm hợp đồng có hiệu lực (hoặc theo thời hạn quy định trong thư chấp thuận)."
      ]
    },
    {
      "stepTitle": "Phát hành Bảo lãnh tiền tạm ứng và thu hồi bảo lãnh dự thầu",
      "actions": [
        "Nộp Bảo lãnh tiền tạm ứng có giá trị tương đương số tiền tạm ứng (nếu hợp đồng quy định tạm ứng > 1 tỷ đồng hoặc theo quy định hợp đồng) trước khi Chủ đầu tư chuyển tiền.",
        "Yêu cầu Bên mời thầu giải tỏa/hoàn trả Bảo lãnh dự thầu ngay sau khi đã nộp Bảo lãnh thực hiện hợp đồng và ký hợp đồng."
      ]
    },
    {
      "stepTitle": "Kiểm soát hồ sơ giải ngân tại Kho bạc Nhà nước (KBNN)",
      "actions": [
        "Chuẩn bị bộ hồ sơ kiểm soát chi theo Nghị định 99/2021/NĐ-CP: Giấy đề nghị thanh toán vốn, Chứng từ chuyển tiền, Bảng xác định giá trị khối lượng hoàn thành theo hợp đồng.",
        "Theo dõi tiến độ giải ngân kế hoạch vốn năm (đặc biệt lưu ý thời hạn giải ngân trước 31/01 năm sau để tránh bị hủy dự toán)."
      ]
    },
    {
      "stepTitle": "Theo dõi thu hồi tạm ứng và giảm dần giá trị bảo lãnh",
      "actions": [
        "Đảm bảo tỷ lệ thu hồi tạm ứng qua từng đợt thanh toán đúng công thức hợp đồng để thu hồi hết 100% tạm ứng khi giá trị thanh toán đạt mốc quy định (thường là 80% giá trị hợp đồng).",
        "Làm văn bản đề nghị giảm giá trị Bảo lãnh tiền tạm ứng tương ứng với phần tạm ứng đã thu hồi."
      ]
    },
    {
      "stepTitle": "Gia hạn bảo lãnh kịp thời và giải tỏa khi hoàn thành hợp đồng",
      "actions": [
        "Thiết lập cảnh báo trước 30 ngày khi Bảo lãnh thực hiện hợp đồng hoặc Bảo lãnh tạm ứng sắp hết hạn; nếu hợp đồng chưa xong phải gia hạn ngay.",
        "Chuyển tiếp sang Bảo lãnh bảo hành (thường 3%-5%) để giải tỏa Bảo lãnh thực hiện hợp đồng sau khi ký Biên bản nghiệm thu bàn giao."
      ]
    }
  ],
  "rules": [
    "Mức Bảo đảm thực hiện hợp đồng (Luật Đấu thầu 2023): Từ 2% đến 10% giá hợp đồng tùy theo quy mô và tính chất gói thầu.",
    "Thu hồi tiền tạm ứng (Nghị định 37/2015 & 99/2021): Tiền tạm ứng phải được thu hồi dần qua các lần thanh toán khối lượng hoàn thành và thu hồi hết khi tổng giá trị thanh toán đạt 80% giá trị hợp đồng.",
    "Hiệu lực của Bảo đảm thực hiện hợp đồng phải kéo dài cho đến khi công trình được nghiệm thu bàn giao và chuyển sang nghĩa vụ bảo hành (nếu có)."
  ],
  "pitfalls": [
    "Chậm nộp Bảo lãnh thực hiện hợp đồng quá thời hạn quy định dẫn đến bị tịch thu Bảo đảm dự thầu và hủy kết quả trúng thầu.",
    "Quên gia hạn Bảo lãnh thực hiện hợp đồng khi công trình kéo dài tiến độ, khiến Kho bạc hoặc Chủ đầu tư tạm dừng giải ngân các đợt thanh toán.",
    "Dồn hồ sơ thanh toán khối lượng vào cuối tháng 12 gây quá tải tại Kho bạc Nhà nước và lỡ hạn giải ngân kế hoạch vốn năm."
  ],
  "checklist": [
    "Bảng theo dõi hiệu lực các loại Bảo lãnh (Dự thầu, Thực hiện HĐ, Tạm ứng, Bảo hành).",
    "Checklist hồ sơ kiểm soát chi và giải ngân tại Kho bạc Nhà nước theo Nghị định 99/2021/NĐ-CP.",
    "Bảng tính theo dõi lũy kế giải ngân và thu hồi tiền tạm ứng qua từng đợt IPC.",
    "Mẫu Công văn đề nghị giảm giá trị bảo lãnh tạm ứng và hoàn trả bảo lãnh thực hiện hợp đồng."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
