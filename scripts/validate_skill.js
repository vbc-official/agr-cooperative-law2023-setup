#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
