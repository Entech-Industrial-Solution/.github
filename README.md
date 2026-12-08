# .github

กติกาและ template กลางของ org ENTECH-Industrial-Solution ไฟล์ในนี้ใช้กับทุก repo ที่ไม่มีไฟล์ชื่อเดียวกันของตัวเอง

| ไฟล์ | ใช้ทำอะไร |
|---|---|
| [CONTRIBUTING.md](CONTRIBUTING.md) | กติกาหลัก: branch, PR, commit, ไฟล์ไหนเก็บที่ไหน, ความลับ, โค้ด, Web UI ของหุ่น **เริ่มอ่านที่นี่** |
| [RELEASING.md](RELEASING.md) | ออก release, เลขเวอร์ชัน, release notes, ติดตั้ง tag บนหุ่น |
| [pull_request_template.md](pull_request_template.md) | แบบฟอร์มคำอธิบาย PR ที่ GitHub เติมให้อัตโนมัติ (ต้องอยู่ที่ root ห้ามย้ายเข้า `templates/`) |
| [templates/](templates/) | ไฟล์ให้ copy ไปใช้ในแต่ละ repo: README, `.gitignore`, `download_assets.sh`, `release.yml`, `ruff.toml`, `.pre-commit-config.yaml`, `ci.yml`, `dependabot.yml`, `eslint.config.mjs`, `.prettierrc`, `.prettierignore` |
| [.github/workflows/](.github/workflows/) | ตัวตรวจกลาง (ชื่อ PR, ruff, pytest, JS) ที่ `ci.yml` ของแต่ละ repo เรียกใช้ ดู CONTRIBUTING ข้อ 5 |
| [profile/README.md](profile/README.md) | หน้าโปรไฟล์ของ org บน GitHub |

repo นี้เป็น **public** อย่าใส่ IP ของหุ่น รหัสผ่าน ชื่อลูกค้า หรือข้อมูลภายใน
