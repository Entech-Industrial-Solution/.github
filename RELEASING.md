# Releases และเวอร์ชัน

ใช้คู่กับ [CONTRIBUTING.md](CONTRIBUTING.md) · **[ข้อเสนอ]** = ยังรอทีมตกลง

## ออก release เมื่อไหร่

ออกเมื่อโค้ดจะไปอยู่ **นอกโต๊ะ dev** ได้แก่ เดโม่ลูกค้า อบรม ส่งมอบงาน หรือติดตั้งลงหุ่นที่คนอื่นจะใช้
ไม่ต้องออกทุกครั้งที่ merge

หุ่นที่ใช้งานจริงต้อง checkout **tag** เสมอ ไม่ใช่ `main` จะได้ตอบได้ทันทีว่า "หุ่นตัวนี้รันเวอร์ชันอะไร"

## เลขเวอร์ชัน `vMAJOR.MINOR.PATCH`

| เปลี่ยนเลข | เมื่อ | ตัวอย่าง |
|---|---|---|
| **MAJOR** `v2.0.0` | ของเดิมใช้ต่อไม่ได้ ต้องแก้ของที่อื่นหรือติดตั้งใหม่ | เปลี่ยนชื่อ topic/API, เปลี่ยน ROS distro, เปลี่ยนรูปแบบไฟล์ config |
| **MINOR** `v1.3.0` | เพิ่มความสามารถ ของเดิมยังใช้ได้ | เพิ่มหน้าเว็บ, เพิ่ม parameter ที่มีค่าเริ่มต้น |
| **PATCH** `v1.2.1` | แก้บั๊ก ไม่เพิ่มอะไร | แก้กล้องไม่ต่อใหม่หลัง Wi-Fi หลุด |

- โปรเจกต์ที่ยังไม่นิ่ง เริ่มที่ `v0.1.0` และถือว่า MINOR อาจทำของเดิมพังได้ พอใช้งานกับลูกค้าจริงค่อยขึ้น `v1.0.0`
- release ของไฟล์ใหญ่ (weights, แผนที่) ใช้ tag แยก `assets-vN` ดู CONTRIBUTING ข้อ 4

## ขั้นตอน

1. **ทดสอบ `main` กับหุ่นจริง** อย่างน้อยหนึ่งตัวที่จะใช้งาน
2. **เปิด PR `chore: release v1.3.0`** ที่อัปเดตเลขเวอร์ชันในไฟล์ของโปรเจกต์ (`package.xml`, `setup.py`, `package.json` …) ถ้ามี
3. **merge แล้วสร้าง release**
   ```bash
   gh release create v1.3.0 --target main --generate-notes --notes-start-tag v1.2.0
   ```
   หรือในหน้าเว็บ: Releases → Draft a new release → ใส่ tag → เลือก Previous tag → กด **Generate release notes**
   `v1.2.0` คือ release ของโค้ดครั้งก่อน (ไม่ใช่ `assets-vN`) release แรกของ repo ไม่ต้องใส่
4. **แก้ release notes** เพิ่มหัวข้อ "ทดสอบกับ" และ "ต้องทำตอนอัปเกรด" (ดูแบบฟอร์มด้านล่าง) ส่วนรายการ PR ระบบใส่ให้แล้วจากชื่อ PR
5. **ติดตั้งบนหุ่น**
   ```bash
   git fetch --tags && git checkout v1.3.0
   ```
   แล้ว build ใหม่ถ้าโปรเจกต์ต้อง build (เช่น `colcon build`) · repo private บนหุ่นใช้ token ชั่วคราวตาม CONTRIBUTING ข้อ 4 (ใส่เป็นรหัสผ่านตอน git ถาม)

**เจอบั๊กระหว่างเดโม่/อบรม** — แก้ผ่าน PR เข้า `main` ตามปกติ แล้วออก PATCH (`v1.3.1`) อย่าแก้ไฟล์บนหุ่นตรง ๆ โดยไม่ commit กลับ

## แบบฟอร์ม release notes

```markdown
**ทดสอบกับ:** QCar2 #1, #2 (Ubuntu 22.04, ROS 2 Humble)

<!-- รายการที่ Generate release notes สร้างให้ -->

**ต้องทำตอนอัปเกรด**
- ไม่มี / หรือ: `rosdep install --from-paths src -i -y` ใหม่ (เพิ่ม aiohttp-cors)
- Breaking: topic `/cmd` เปลี่ยนเป็น `/cmd_vel`
```

## จัดหมวดรายการอัตโนมัติ (ไม่บังคับ)

ถ้าอยากให้ Generate release notes แยกหมวด "What's new / Bug fixes / Breaking changes" ให้ copy [templates/release.yml](templates/release.yml) ไปไว้ที่ `.github/release.yml` **ในแต่ละ repo** (ไฟล์นี้ไม่สืบทอดจาก repo `.github` ของ org)
ระบบแยกหมวดตาม **label ของ PR** จึงต้องติด label `feature` / `fix` / `docs` / `breaking` ตอนเปิด PR ด้วย ถ้าไม่ติด PR จะไปอยู่หมวด "Other" [ข้อเสนอ]

label เหล่านี้ GitHub ไม่ได้สร้างให้ ต้องสร้างครั้งเดียวในแต่ละ repo
```bash
for l in feature fix docs breaking; do gh label create "$l"; done
```
