import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
