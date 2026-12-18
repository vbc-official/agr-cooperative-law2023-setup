#!/usr/bin/env python3
"""Python runner and input validator for agr-cooperative-law2023-setup."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "380",
  "slug": "agr-cooperative-law2023-setup",
  "title": "Thành lập và tổ chức đại hội Hợp tác xã theo Luật Hợp tác xã 2023",
  "description": "Hướng dẫn trọn bộ thủ tục thành lập mới hoặc chuyển đổi Hợp tác xã, Tổ hợp tác theo Luật Hợp tác xã số 17/2023/QH15 (hiệu lực từ 01/07/2024), bao gồm soạn Điều lệ, Phương án sản xuất kinh doanh, tổ chức Đại hội thành lập và đăng ký kinh doanh.",
  "category": "Nông nghiệp, OCOP, HTX & ESG Xanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Thông tin sáng lập viên & thành viên",
      "detail": "Danh sách tối thiểu 05 thành viên chính thức (cá nhân hoặc pháp nhân), phân loại thành viên chính thức, thành viên liên kết góp vốn và không góp vốn."
    },
    {
      "field": "Tên, trụ sở & ngành nghề",
      "detail": "Tên dự kiến của HTX, địa chỉ trụ sở chính, mã ngành nghề kinh doanh theo VSIC 2018."
    },
    {
      "field": "Vốn điều lệ & tỷ lệ góp vốn",
      "detail": "Tổng vốn điều lệ dự kiến, phần vốn góp của từng thành viên và thời hạn góp đủ vốn (tối đa 06 tháng kể từ ngày cấp Giấy chứng nhận ĐKHTX)."
    },
    {
      "field": "Mô hình quản trị dự kiến",
      "detail": "Lựa chọn Tổ chức quản trị đầy đủ (Hội đồng quản trị, Giám đốc, Ban kiểm soát) hoặc Tổ chức quản trị rút gọn (Giám đốc và Kiểm soát viên)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chuẩn bị Đề án thành lập và phân loại thành viên theo Luật 2023",
      "actions": [
        "Xác định đủ tối thiểu 05 thành viên chính thức (giảm so với mức 07 của Luật 2012) và rà soát tư cách thành viên liên kết góp vốn/không góp vốn nếu có.",
        "Lựa chọn mô hình quản trị phù hợp quy mô: quản trị rút gọn (nếu HTX quy mô siêu nhỏ/nhỏ dưới ngưỡng luật định) hoặc quản trị đầy đủ."
      ]
    },
    {
      "stepTitle": "Soạn thảo Điều lệ Hợp tác xã và Phương án sản xuất kinh doanh",
      "actions": [
        "Soạn Điều lệ HTX bám sát các nội dung bắt buộc tại Điều 24 Luật HTX 2023: tỷ lệ cung ứng dịch vụ ra bên ngoài tối đa, tỷ lệ trích lập Quỹ chung không chia, cơ chế phân phối thu nhập theo mức độ sử dụng sản phẩm dịch vụ và theo vốn góp.",
        "Lập Phương án sản xuất kinh doanh khả thi (thị trường đầu ra, chi phí, doanh thu, nguồn vốn và phân công nhiệm vụ)."
      ]
    },
    {
      "stepTitle": "Tổ chức Hội nghị thành lập Hợp tác xã",
      "actions": [
        "Triệu tập toàn bộ sáng lập viên họp thông qua Điều lệ, Phương án SXKD, bầu Hội đồng quản trị (hoặc Giám đốc), Chủ tịch HĐQT và Ban kiểm soát/Kiểm soát viên.",
        "Lập Biên bản Hội nghị thành lập và Nghị quyết thông qua các nội dung với chữ ký xác nhận của các sáng lập viên tham gia."
      ]
    },
    {
      "stepTitle": "Nộp hồ sơ đăng ký Hợp tác xã tại cơ quan đăng ký kinh doanh",
      "actions": [
        "Chuẩn bị bộ hồ sơ theo Thông tư 09/2024/TT-BKHĐT (Giấy đề nghị đăng ký, Điều lệ, Nghị quyết thành lập, Danh sách thành viên, Danh sách người đại diện theo pháp luật).",
        "Nộp hồ sơ trực tiếp hoặc qua Cổng thông tin quốc gia về đăng ký HTX (Phòng Tài chính - Kế hoạch cấp huyện) để nhận Giấy chứng nhận đăng ký HTX kèm Mã số thuế."
      ]
    },
    {
      "stepTitle": "Hoàn tất thủ tục sau thành lập",
      "actions": [
        "Khắc con dấu pháp nhân, mở tài khoản ngân hàng, đăng ký chữ ký số, nộp hồ sơ khai thuế ban đầu và thông báo phát hành hóa đơn điện tử.",
        "Thu đủ vốn góp điều lệ trong vòng 06 tháng kể từ ngày được cấp phép và cấp Giấy chứng nhận phần vốn góp cho từng thành viên."
      ]
    }
  ],
  "rules": [
    "Số lượng thành viên tối thiểu thành lập HTX theo Luật 2023 là 05 thành viên chính thức (Liên hiệp HTX là 03 HTX thành viên).",
    "Giới hạn tỷ lệ vốn góp: Phần vốn góp của một thành viên chính thức không vượt quá 30% vốn điều lệ của HTX (tổng vốn góp của các thành viên liên kết góp vốn cũng không vượt quá 30% vốn điều lệ).",
    "Quỹ chung không chia: Luật HTX 2023 quy định tỷ lệ trích lập tối thiểu vào Quỹ chung không chia từ thu nhập hàng năm (tối thiểu 5% đối với HTX, hoặc cao hơn theo Điều lệ) để bảo toàn tài sản chung."
  ],
  "pitfalls": [
    "Vẫn dùng mẫu Điều lệ cũ theo Luật HTX 2012 (yêu cầu 7 thành viên, không phân biệt thành viên liên kết góp vốn, thiếu quy định về giao dịch nội bộ và Quỹ chung không chia).",
    "Thành viên góp vốn quá 30% vốn điều lệ hoặc không thực hiện góp đủ vốn trong 06 tháng nhưng không làm thủ tục điều chỉnh giảm vốn điều lệ.",
    "Nhầm lẫn giữa Tổ hợp tác (không có tư cách pháp nhân, đăng ký tại UBND cấp xã/cơ quan ĐKKD theo NĐ 92/2024) với Hợp tác xã (có tư cách pháp nhân)."
  ],
  "checklist": [
    "Bộ Điều lệ Hợp tác xã chuẩn hóa theo Luật Hợp tác xã 2023",
    "Kịch bản, Biên bản và Nghị quyết Hội nghị thành lập Hợp tác xã",
    "Phương án sản xuất kinh doanh và Danh sách thành viên phân loại theo tỷ lệ vốn góp",
    "Checklist hồ sơ nộp đăng ký HTX theo Thông tư 09/2024/TT-BKHĐT và việc cần làm sau cấp phép"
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
