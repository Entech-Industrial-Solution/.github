# การทำงานร่วมกันใน ENTECH-Industrial-Solution

เอกสารนี้ใช้กับทุก repo ใน org ที่ไม่มี `CONTRIBUTING.md` ของตัวเอง
เป้าหมายคือให้ใครก็ตามในทีมเปิด repo ไหนก็ได้แล้วรัน แก้ และส่งต่องานได้ โดยไม่ต้องถามคนที่เขียน

> repo นี้เป็น **public** อย่าใส่ IP ของหุ่น รหัสผ่าน ชื่อลูกค้า หรือข้อมูลภายในลงในไฟล์ใด ๆ ที่นี่

> **[ข้อเสนอ]** = ทีมยังไม่ได้ตกลงกัน ใช้ไปก่อนได้ ถ้าไม่เห็นด้วยให้เสนอแก้ผ่าน PR (ดูข้อ 7)

---

## 1. Repository

**ชื่อ repo** [ข้อเสนอ] — ตัวพิมพ์เล็กทั้งหมด คั่นด้วย `_` รูปแบบ `<brand>_<robot-or-product>_<what>`

| ใช้ | ไม่ใช้ |
|---|---|
| `quanser_qcar2_sim`, `hiwonder_web_ui`, `entech_dashboard` | `-robot-demo` (ขึ้นต้นด้วย `-` ทำให้คำสั่ง git/shell พัง), `My_Robot_UI`, `Robot-Demo-WebApp` (ตัวพิมพ์ใหญ่/ตัวคั่นปนกัน) |

เปลี่ยนชื่อ repo เดิมได้เลย GitHub redirect URL เก่าให้อัตโนมัติ (แต่ควรอัปเดต remote ในเครื่องด้วย `git remote set-url`)

**การมองเห็น** — สร้าง repo ใหม่เป็น **private** เสมอ จะเปิด public ได้เมื่อมีเหตุผล (เช่น ใช้ในเวิร์กช็อปที่ผู้เรียนต้อง clone) และตรวจแล้วว่าไม่มีความลับในประวัติ commit

**ทุก repo ต้องมี** — `README.md` (ดู [templates/README.template.md](templates/README.template.md)), `.gitignore` (เริ่มจาก [templates/python-ros.gitignore](templates/python-ros.gitignore)) และ description สั้น ๆ ในหน้า repo

### เอางานที่มีอยู่แล้วเข้า org [ข้อเสนอ]

ใช้ตอนย้ายโปรเจกต์ที่ทำไว้ที่อื่นเข้ามา เช่น repo ส่วนตัว repo ในบัญชีอื่น หรือโฟลเดอร์ในเครื่องที่ยังไม่ขึ้น GitHub ทำตามลำดับ เพราะบางอย่างแก้ทีหลังไม่ได้

1. **ตรวจก่อน ยังไม่ต้องแก้** — หาความลับและ IP ของหุ่นทั้งในไฟล์ปัจจุบันและใน**ประวัติ commit** หา `.venv/` `node_modules/` `build/` `install/` `log/` `.engine` และไฟล์ที่ใหญ่เกิน 50 MB ที่เคย commit ไป และดูว่าชื่อ repo ตรงกติกาหรือยัง
   ```bash
   git log --all --name-only --format= | sort -u                      # ทุกไฟล์ที่เคย commit
   git log --all -p | grep -inE "password|passwd|token|api[_-]?key|secret|PRIVATE KEY"
   gitleaks git .                                                     # สแกนความลับทั้งประวัติ (ถ้าติดตั้งไว้)
   git log --all -p | grep -nE "([0-9]{1,3}\.){3}[0-9]{1,3}"           # IP ที่เคย commit
   # ไฟล์เกิน 50 MB ที่เคย commit
   git rev-list --objects --all | git cat-file --batch-check='%(objecttype) %(objectsize) %(rest)' | awk '$1=="blob" && $2>50*1024*1024'
   ```
2. **เจอความลับในประวัติ: หยุด** — เปลี่ยนรหัส/key นั้นก่อนเสมอ ถ้าจะลบออกจากประวัติ (เช่น `git filter-repo`) ต้องทำ**ก่อนย้าย** และคุยกันก่อน เพราะเป็นการเขียนประวัติใหม่
3. **ย้ายเข้า org** เป็น **private** และตั้งชื่อตามกติกาข้างบน
   - อยู่บน GitHub แล้ว: ใช้ **Transfer** (Settings → Danger Zone → Transfer ownership) จะเก็บประวัติ issue และ PR ไว้ครบ และ URL เก่า redirect ให้
     ```bash
     gh api repos/<owner>/<repo>/transfer -f new_owner=ENTECH-Industrial-Solution -f new_name=<ชื่อใหม่>
     ```
     Transfer ไม่เปลี่ยน visibility ถ้า repo เดิมเป็น public ให้เปลี่ยนเป็น private หลังย้าย
   - มีแค่ในเครื่อง: สร้าง repo ใหม่แล้ว push ครั้งแรก (ครั้งนี้ครั้งเดียวที่ push เข้า `main` ตรงได้ เพราะ repo ยังว่าง)
     ```bash
     gh repo create ENTECH-Industrial-Solution/<ชื่อ> --private --source . --push
     ```
4. **ทำให้ตรงมาตรฐานผ่าน PR** ใน repo ใหม่ตามปกติ — `git rm -r --cached` ของที่ไม่ควรอยู่ใน repo, เพิ่ม `.gitignore` และ `README.md` จาก templates, ย้ายไฟล์ใหญ่ไป Releases (ข้อ 4), ใส่ description
5. **ทุกคนที่ clone ไว้** อัปเดต remote: `git remote set-url origin https://github.com/ENTECH-Industrial-Solution/<ชื่อ>.git`

ถ้าใช้ AI ช่วยทำ ให้ติดตั้ง Agent Skills ของทีมก่อนเริ่ม (วิธีติดตั้งอยู่ใน README ของ repo [`skills`](https://github.com/ENTECH-Industrial-Solution/skills) ซึ่งเป็น private) skill `entech-contributing` มีขั้นตอนนี้อยู่แล้ว และจะใส่ `AGENTS.md` ให้ด้วย

## 2. Branch และ Pull Request

- `main` = เวอร์ชันที่รันได้จริง **ห้าม push ตรง** ทุกการเปลี่ยนแปลงเข้าทาง PR
- org ใช้ GitHub แผน Free ซึ่งตั้ง branch rule ให้ repo private ไม่ได้ ข้อนี้และข้อ approve ด้านล่างจึงเป็น**ข้อตกลงของทีม** GitHub ไม่ได้บล็อกให้
- ชื่อ branch: `<type>/<คำอธิบายสั้น-kebab-case>` เช่น `feature/sdk-bridge`, `fix/isaac-import-6.1`, `docs/install-ubuntu`
  - type: `feature` `fix` `docs` `refactor` `chore` `test` (ชื่อ branch ใช้ `feature` แต่ชื่อ PR และ commit ใช้ `feat` ดูข้อ 3)
- PR ต้องได้ **approve จากอีกคนอย่างน้อย 1 คน** ก่อน merge ห้าม approve/merge PR ของตัวเองโดยไม่มีคนดู [ข้อเสนอ]
- ผู้รีวิวตอบภายใน **1 วันทำงาน** ถ้าด่วน (เช่น ก่อนเดโม่ลูกค้า) ทักในแชทได้เลย
- PR เล็กดีกว่า PR ใหญ่: หนึ่ง PR = หนึ่งเรื่อง
- **ชื่อ PR ใช้รูปแบบเดียวกับ commit** (ข้อ 3) เช่น `fix(rospider): stop video in hidden tabs` เพราะชื่อ PR จะกลายเป็น commit บน `main` และเป็นรายการใน release notes · CI ตรวจชื่อ PR ให้ (ข้อ 5)
- Merge แบบ **Squash and merge** เพื่อให้ประวัติ `main` อ่านง่าย [ข้อเสนอ]
- ก่อนเดโม่/อบรม: ออก release และให้หุ่น checkout tag นั้น ไม่ใช่ `main` — ดู [RELEASING.md](RELEASING.md)

## 3. Commit

**ตัวตน** — แต่ละคนใช้อีเมลเดียวที่ผูกกับบัญชี GitHub ของตัวเอง **ไม่ใช้บัญชีกลางของบริษัท** เพื่อให้ไล่ได้ว่าใครแก้อะไร

```bash
git config --global user.name  "ชื่อ นามสกุล"
git config --global user.email "อีเมลที่ผูกกับ GitHub"
```

**ข้อความ commit** [ข้อเสนอ] — รูปแบบ `<type>(<scope>): <สรุปสั้น>` ภาษาอังกฤษ ไม่เกิน ~72 ตัวอักษร บอกว่า *ทำอะไร* ส่วน *ทำไม* ใส่ในบรรทัดถัดไปหรือใน PR

type ที่ CI รับ: `feat` `fix` `docs` `style` `refactor` `perf` `test` `build` `ci` `chore` `revert` (ไม่รับ `feature`) ส่วน `(<scope>)` จะใส่หรือไม่ก็ได้

ที่**บังคับ**คือชื่อ PR (CI ตรวจ) ส่วน commit ระหว่างทำงานใน branch เขียนแบบไหนก็ได้ เพราะ squash merge แล้วบน `main` จะเหลือแค่ชื่อ PR แต่แนะนำให้ใช้รูปแบบเดียวกัน

```
fix(rospider): stop video in hidden tabs
feat(qcar2_web): add steering slider
docs: install steps for Ubuntu 22.04
```

## 4. ไฟล์: อะไรเก็บที่ไหน

หลักคือ **clone แล้วต้องรันได้** ไฟล์ที่จำเป็นต่อการรันอยู่บน GitHub เสมอ แต่เลือกวิธีเก็บตามชนิดไฟล์

| ชนิดไฟล์ | ตัวอย่าง | เก็บที่ |
|---|---|---|
| ส่วนหนึ่งของหุ่น/โมเดล ไม่เกิน ~50 MB และไม่ค่อยเปลี่ยน | STL/DAE ใน `*_description`, `.usda`, `.xacro`, แผนที่เล็ก | **commit ปกติ** |
| ไฟล์ใหญ่ที่ต้องใช้รัน แต่ออกเป็นรุ่น ๆ | weights `.pt`/`.onnx`, แผนที่ที่สแกนจากหุ่น, dataset | **GitHub Releases** + `scripts/download_assets.sh` (ดู [templates/download_assets.sh](templates/download_assets.sh)) |
| ไฟล์ใหญ่ที่ต้องเปลี่ยนไปพร้อมโค้ดแทบทุกครั้ง | ฉาก USD ขนาดใหญ่ | **Git LFS** — คุยกันก่อนใช้ [ข้อเสนอ] |
| ไฟล์ที่ generate เองได้ | `.venv/`, `node_modules/`, `__pycache__/`, `build/` `install/` `log/`, TensorRT `.engine` | **ไม่เก็บ** — ใช้ `requirements.txt` / `package.json` / สคริปต์ build |
| เอกสารที่ไม่ได้ใช้ตอนรัน | PDF คู่มือ, courseware ของผู้ผลิต | **SharePoint** (โฟลเดอร์ตามแบรนด์) + ลิงก์ใน README |

**ข้อจำกัดของ GitHub** — ไฟล์ใน repo เกิน 50 MiB จะมีคำเตือน เกิน 100 MiB push ไม่ได้ · Release แต่ละไฟล์ต้องไม่เกิน 2 GiB ไม่จำกัดขนาดรวมและ bandwidth · LFS ของ org แบบ Free มีโควตา storage/bandwidth อย่างละ 10 GiB และทุกครั้งที่มีคน clone (รวมผู้เข้าอบรมใน repo public) จะนับโควตาของเรา

**การใช้ Releases**
- ตั้งชื่อ tag ของไฟล์แยกจากเวอร์ชันโค้ด เช่น `assets-v3` และให้สคริปต์ดาวน์โหลดระบุ tag ตายตัว ห้ามดึง "latest"
- สร้าง release ของไฟล์ด้วย `--latest=false` เพื่อไม่ให้ขึ้นเป็น Latest แทนเวอร์ชันโค้ด
- ไฟล์เปลี่ยน = ออก release ใหม่ + อัปเดต `assets.sha256` ใน PR เดียวกับโค้ดที่ใช้ไฟล์นั้น อย่าอัปโหลดทับไฟล์เดิม
- repo private: เครื่อง dev ของตัวเองใช้ `gh auth login` ได้
- **หุ่นและเครื่องที่ลูกค้าหรือผู้อบรมใช้ ห้ามล็อกอินบัญชีส่วนตัวทิ้งไว้** ใช้ fine-grained token ที่ให้สิทธิ์ Contents: Read-only เฉพาะ repo นั้น ตั้งวันหมดอายุสั้น ใส่เฉพาะตอนใช้ แล้ว `unset` และ revoke ก่อนส่งมอบ
  ```bash
  read -rs GH_TOKEN && export GH_TOKEN   # วาง token (ไม่แสดงบนจอ ไม่เข้า shell history)
  ./scripts/download_assets.sh           # ต้องมี gh บนเครื่อง
  unset GH_TOKEN
  ```

**ความลับ — ห้าม commit เด็ดขาด**

| สิ่งที่ห้าม | ทำแทนด้วย |
|---|---|
| `.env`, key, token, รหัสผ่าน (รวมถึงรหัส default ของหุ่น เช่น Jetson) | ROS parameter, argument หรือ environment variable + `.env.example` ที่มีแต่ค่าตัวอย่าง |
| IP ของหุ่นฮาร์ดโค้ดในโค้ด | parameter / argument / ไฟล์ config ที่ไม่ commit |

ถ้าเผลอ commit ความลับไปแล้ว: **เปลี่ยนรหัส/key นั้นทันที** แล้วค่อยลบออก (การลบไฟล์ไม่ได้ลบจากประวัติ git)

## 5. โค้ด

**Python** — ใช้ [ruff](https://docs.astral.sh/ruff/) ทั้ง lint และ format (`ruff check . && ruff format .`) ความยาวบรรทัด 100 กฎอยู่ใน [templates/ruff.toml](templates/ruff.toml) ฟังก์ชันที่ไฟล์อื่นเรียกใช้ให้ใส่ type hints เช่น `def clamp_speed(v: float, max_speed: float) -> float:` (CI ไม่ตรวจข้อนี้) [ข้อเสนอ]

CI และ pre-commit ล็อก ruff เวอร์ชันเดียวกัน ถ้าจะอัปเวอร์ชันให้แก้ทั้ง [python.yml](.github/workflows/python.yml) และ [.pre-commit-config.yaml](templates/.pre-commit-config.yaml) ใน PR เดียว

**TypeScript / JavaScript** — ESLint + Prettier [ข้อเสนอ]
- repo ที่ใช้ framework (Next.js, Vite) ใช้ config ESLint ที่ framework สร้างให้
- JS ล้วนที่โหลดด้วย `<script>` (เช่น `robot_web_ui`) ใช้ [templates/eslint.config.mjs](templates/eslint.config.mjs), [templates/.prettierrc](templates/.prettierrc) และ [templates/.prettierignore](templates/.prettierignore)
  - library ที่ copy มาให้ไว้ใน `vendor/` หรือใช้ชื่อ `*.min.js` จะไม่ถูกตรวจ
  - ฟังก์ชันที่ไฟล์หนึ่งประกาศแล้วอีกไฟล์เรียกใช้ ให้เพิ่มชื่อใน `globals` ของ `eslint.config.mjs`
- `package.json` มี script ชื่อ `lint`, `format:check` (และ `typecheck` ถ้าเป็น TS) CI จะเรียก script เหล่านี้ ตัวไหนไม่มีจะข้าม
  ```json
  "scripts": { "lint": "eslint .", "format": "prettier --write .", "format:check": "prettier --check ." }
  ```
**ROS 2**
- ชื่อ package, node, topic เป็น `snake_case`
- ค่าที่เปลี่ยนตามหุ่น/สถานที่ (IP, port, topic, ความเร็วสูงสุด) ต้องเป็น parameter
- ระบุ ROS distro ที่รองรับใน README และ `package.xml`

**ทุกโปรเจกต์ที่คุยกับหุ่น** ควรมีวิธีรัน *โดยไม่มีหุ่น* (fake robot / sim / `--fake`) เพื่อให้คนอื่นลองและรีวิวได้

**ภาษา** [ข้อเสนอ] — README และ commit เป็นภาษาอังกฤษ (ลูกค้าและผู้ผลิตอ่านได้) คอมเมนต์ในโค้ดใช้ไทยหรืออังกฤษก็ได้ แต่ให้เหมือนกันทั้ง repo

### ตรวจอัตโนมัติ [ข้อเสนอ]

กติกาที่เครื่องตรวจได้ ให้เครื่องตรวจ คนจะได้ไม่ต้องจำ และไม่ต้องเถียงกันเรื่อง style ในรีวิว ทุก repo ใส่ไฟล์เหล่านี้จาก [templates/](templates/)

| ไฟล์ | วางที่ | ทำอะไร |
|---|---|---|
| [ruff.toml](templates/ruff.toml) | root ของ repo | กฎ lint/format ชุดเดียวกันทุก repo (repo ที่มี Python) |
| [.pre-commit-config.yaml](templates/.pre-commit-config.yaml) | root ของ repo | ตรวจในเครื่องก่อน commit: ruff, ความลับ (gitleaks), ไฟล์เกิน 50 MB, บรรทัดว่างท้ายไฟล์ |
| [ci.yml](templates/ci.yml) | `.github/workflows/ci.yml` | ตรวจทุก PR บน GitHub: ชื่อ PR, ruff และ pytest ถ้ามี `tests/`, script `lint` / `format:check` / `typecheck` ของ JS ลบ job ของภาษาที่ repo ไม่มีออก |
| [dependabot.yml](templates/dependabot.yml) | `.github/dependabot.yml` | เปิด PR อัปเวอร์ชัน library ให้เดือนละครั้ง (ดูหัวข้อ Dependency) |

- ครั้งแรกในแต่ละเครื่อง: `pip install pre-commit` แล้วรัน `pre-commit install` ใน repo
- CI ไม่ผ่านเพราะ format → รัน `ruff format .` แล้ว push ใหม่ · เพราะ lint → `ruff check --fix .` ข้อที่เหลือแก้เอง
- repo เดิมที่เพิ่งเปิดใช้จะมี error เยอะ ให้แก้ทั้งหมดใน PR แยก (`style: apply ruff`) ไม่ปนกับงานอื่น
- pre-commit ข้ามได้ด้วย `--no-verify` และ CI ไม่ได้ scan ความลับ เรื่องความลับในข้อ 4 จึงยังเป็นหน้าที่ของคน commit

### Dependency [ข้อเสนอ]

หุ่นที่ติดตั้งวันนี้กับเดือนหน้าต้องได้ library เวอร์ชันเดียวกัน ไม่อย่างนั้นโค้ดเดิมอาจพังเองโดยไม่มีใครแก้อะไร (เช่นตอน numpy 2 ออกมาแล้ว `cv_bridge` ของ ROS 2 Humble ใช้ไม่ได้)

- **Python** — ใน `requirements.txt` ระบุเวอร์ชันตรง ๆ เช่น `numpy==1.26.4` เฉพาะ library ที่ import เอง อย่าใช้ `pip freeze` ทั้งเครื่อง (เครื่องที่ลง ROS จะได้ library ที่ไม่เกี่ยวมาเป็นร้อยตัว) ส่วน package ของ ROS ใส่ใน `package.xml` ตามปกติ
- **JS** — commit `package-lock.json` และติดตั้งด้วย `npm ci` ไม่ใช่ `npm install`
- **อัปเวอร์ชัน** — ทำผ่าน PR และทดสอบกับ sim หรือหุ่นก่อน merge Dependabot จะเปิด PR ให้เดือนละครั้ง (ชื่อ `chore(deps): ...`) คนดูแล repo รีวิวแล้ว merge
- **แจ้งเตือนช่องโหว่** — เจ้าของ org เปิดครั้งเดียวที่ Organization settings → Code security → Dependabot alerts → Enable all ฟรีทุกแผน

### Test [ข้อเสนอ]

- **logic ที่ไม่แตะหุ่น** (kinematics, parser, state machine เช่น FSM หลบสิ่งกีดขวาง) → เขียน `pytest` ไว้ใน `tests/` แล้ว CI จะรันให้ test ในนี้ต้องรันได้โดยไม่มีหุ่นและไม่ต้องติดตั้ง ROS จึงควรแยก logic ออกจาก node ให้ import ได้โดยไม่ต้องใช้ `rclpy`
- **โค้ดที่คุยกับหุ่น** → ทดสอบผ่านโหมดไม่มีหุ่น (ด้านบน) หรือหุ่นจริง แล้วระบุใน PR ว่าทดสอบแบบไหน
- ไม่กำหนดเปอร์เซ็นต์ coverage แต่แก้บั๊กใน logic เมื่อไหร่ ให้เพิ่ม test ที่จับบั๊กนั้นด้วย

### Error และ logging [ข้อเสนอ]

- **ถ้าการเชื่อมต่อหลุด หรือเกิด exception ใน control loop ต้องสั่งหุ่นหยุด (ความเร็ว 0) ก่อน** แล้วค่อยจบหรือ retry ข้อนี้สำคัญกว่าเรื่อง style ทั้งหมด
- **ฝั่งหุ่นต้องมี watchdog** ถ้าไม่ได้รับคำสั่งใหม่ภายในเวลาที่กำหนด (เป็น parameter เช่น 0.5 วินาที) ให้หยุดเอง เพราะเมื่อโปรแกรมฝั่งส่งตายหรือ Wi-Fi หลุด คำสั่งหยุดอาจไปไม่ถึง
- ฝั่งส่งคำสั่งให้สั่งหยุดด้วย โดยจับให้ครอบคลุม Ctrl+C (`except Exception` ไม่จับ `KeyboardInterrupt`) และลองกด Ctrl+C จริงว่าหุ่นหยุด
  ```python
  try:
      self.step()
  except BaseException:  # รวม Ctrl+C
      self.publish_stop()  # หยุดหุ่นก่อนเสมอ
      raise
  ```
- ใน node ใช้ `self.get_logger()` นอก node ใช้ `logging` ไม่ใช้ `print`
- ห้าม `except:` เปล่า และห้ามจับ `Exception` แล้วเงียบ (ruff ตรวจให้) ให้จับ exception ที่เจาะจง เช่น `ValueError` ถ้าจะโยน exception ใหม่ใช้ `raise NewError(...) from e` เพื่อไม่ให้สาเหตุเดิมหาย
- ข้อความ error บอกชื่อ parameter/topic และค่าที่ได้รับ เช่น `max_speed must be <= 1.0 m/s; got 2.5`

### อื่น ๆ [ข้อเสนอ]

- ไม่ทิ้งโค้ดที่ comment ไว้ git เก็บประวัติให้อยู่แล้ว
- `TODO` ที่ยังค้างตอนขอรีวิว ให้เปิดเป็น issue แล้วอ้างเลข เช่น `# TODO(#12): รองรับ ROS 2 Jazzy`

## 6. Web UI ของหุ่น [ข้อเสนอ]

หุ่นตัวใหม่เริ่มจาก [`robot_web_ui`](https://github.com/ENTECH-Industrial-Solution/robot_web_ui) (theme, layout, camera stream, Thai/English) เพื่อให้ทุกหุ่นหน้าตาและวิธีใช้เหมือนกัน

ถ้าใช้ไม่ได้ (เช่น ROS distro ไม่ตรง, หุ่นมี HTTP API ของผู้ผลิตอยู่แล้ว, ต้องรันบน PC แทนบนหุ่น) **คุยกันก่อนเริ่มเขียน** แล้วเลือกอย่างใดอย่างหนึ่ง:
1. เพิ่มความสามารถนั้นเข้า `robot_web_ui` หรือ
2. แยก repo ได้ แต่ใช้ `theme.css` / `ui.css` / `core.js` ชุดเดียวกัน และเขียนเหตุผลไว้ใน README

## 7. แก้เอกสารนี้

เปิด PR เข้า repo [`.github`](https://github.com/ENTECH-Industrial-Solution/.github) เหมือนโค้ดทั่วไป ทุกคนเสนอแก้ได้

ทุก repo เรียก workflow ใน `.github/workflows/` ที่ `@main` แก้แล้ว merge จะมีผลทั้ง org ทันที จึงต้องมีคนรีวิวก่อนเสมอ repo นี้เป็น public จึงเปิด branch protection ให้ `main` ได้แม้ใช้แผน Free [ข้อเสนอ]

กติกาชุดเดียวกันนี้มีอีกฉบับเป็นภาษาอังกฤษใน Agent Skills ของทีม ซึ่ง AI ใช้อ่าน ถ้าแก้กติกาหรือ template ที่นี่ ให้แก้ skill ที่เกี่ยวข้องด้วย ไม่อย่างนั้น AI จะทำงานตามกติกาเก่า
