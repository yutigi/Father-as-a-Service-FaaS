# พ่อมึง — Father-as-a-Service (FaaS)

> **ถ้ามึงไม่ทำก็ให้พ่อมึงทำ**

![Version](https://img.shields.io/badge/version-1.0-blue) ![Autonomy](https://img.shields.io/badge/autonomy-agent--powered-green) ![Lazy Developer Support](https://img.shields.io/badge/lazy_developer_support-enabled-orange)

AI Agent Skill สำหรับโปรแกรมเมอร์ที่เจองานยาก งานน่าเบื่อ งานที่ทำไม่ได้ หรือแค่ไม่อยากทำ เปลี่ยนภาระของ Developer ให้เป็นหน้าที่ของพ่อมึง ตั้งแต่วิเคราะห์ปัญหา เขียนโค้ด ทดสอบ ไปจนถึงส่งมอบงาน

**Stop struggling. Start delegating.**

## Why พ่อมึง?

- งานยาก — ให้พ่อมึงทำ
- Legacy code อ่านไม่รู้เรื่อง — ให้พ่อมึงทำ
- Bug แก้ไม่หาย — ให้พ่อมึงทำ
- ขี้เกียจเขียน Unit Test — ให้พ่อมึงทำ
- วันศุกร์เย็นแล้วมี Ticket ใหม่ — ให้พ่อมึงทำ

## Installation

พ่อมึงเป็น skill ตามมาตรฐาน [Agent Skills](https://agentskills.io) (โฟลเดอร์ที่มี `SKILL.md`) ใช้ได้กับ agent ที่รองรับมาตรฐานนี้ เช่น Claude Code และ Codex

### ติดตั้งด้วยสคริปต์

**macOS / Linux**

```bash
git clone https://github.com/yutigi/Father-as-a-Service-FaaS.git por-mueng
cd por-mueng
./install.sh
```

**Windows (PowerShell)**

```powershell
git clone https://github.com/yutigi/Father-as-a-Service-FaaS.git por-mueng
cd por-mueng
.\install.ps1
```

ค่าเริ่มต้นจะติดตั้งให้ทั้ง Claude Code และ Codex แบบ user scope (ใช้ได้ทุกโปรเจกต์)

| sh | PowerShell | ผลลัพธ์ |
|---|---|---|
| `./install.sh` | `.\install.ps1` | ติดตั้งทั้ง Claude Code และ Codex |
| `./install.sh claude` | `.\install.ps1 claude` | ติดตั้งให้ Claude Code เท่านั้น |
| `./install.sh codex` | `.\install.ps1 codex` | ติดตั้งให้ Codex เท่านั้น |
| `./install.sh all --project` | `.\install.ps1 all -Project` | ติดตั้งลงโปรเจกต์ปัจจุบัน (commit เข้า repo ให้ทีมใช้ร่วมกันได้) |
| `./install.sh --force` | `.\install.ps1 -Force` | เขียนทับของเดิมโดยไม่ถาม |

> ถ้า PowerShell ไม่ยอมรันสคริปต์ ให้เรียกแบบข้าม policy ครั้งเดียว: `powershell -ExecutionPolicy Bypass -File .\install.ps1`

### ติดตั้งเอง

คัดลอก `SKILL.md` ไปไว้ในโฟลเดอร์ `por-mueng/` ตามตำแหน่งของ agent ที่ใช้

| Agent | User scope | Project scope |
|---|---|---|
| Claude Code | `~/.claude/skills/por-mueng/SKILL.md` | `.claude/skills/por-mueng/SKILL.md` |
| Codex | `~/.agents/skills/por-mueng/SKILL.md` | `.agents/skills/por-mueng/SKILL.md` |

```bash
mkdir -p ~/.claude/skills/por-mueng
curl -fsSL https://raw.githubusercontent.com/yutigi/Father-as-a-Service-FaaS/main/SKILL.md \
  -o ~/.claude/skills/por-mueng/SKILL.md
```

```powershell
$dest = "$HOME\.claude\skills\por-mueng"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/yutigi/Father-as-a-Service-FaaS/main/SKILL.md' -OutFile "$dest\SKILL.md"
```

### เรียกใช้

เปิด agent ใหม่ในโปรเจกต์ที่ต้องการ แล้วเรียก skill

```text
/por-mueng แก้ bug ทั้งหมดใน authentication module
```

- **Claude Code** — skill จะกลายเป็น slash command `/por-mueng` อัตโนมัติ เช็กว่าโหลดแล้วด้วย `/skills`
- **Codex** — พิมพ์ `$` เพื่อ mention skill หรือใช้ `/skills` เพื่อดูรายการ

> `/พ่อมึง` และ `$พ่อมึง` ใช้ได้เฉพาะ agent ที่รองรับ alias ภาษาไทย ถ้าไม่ขึ้นให้เรียก `por-mueng` แทน และนอกจากการเรียกตรงๆ agent ยังเลือก skill นี้เองได้เมื่องานตรงกับ `description`

## Usage Examples

| Command | พ่อมึงทำอะไร |
|---|---|
| `/พ่อมึง fix bugs` | วิเคราะห์และแก้บั๊ก |
| `/พ่อมึง refactor ทั้งโปรเจกต์` | ปรับปรุงโครงสร้างโค้ด |
| `/พ่อมึง เขียน unit test` | เขียนและรันทดสอบ |
| `/พ่อมึง ทำ CI/CD` | จัดการ pipeline |
| `/พ่อมึง optimize performance` | วิเคราะห์และแก้ bottleneck |
| `/พ่อมึง กูไม่อยากทำ ticket นี้` | วิเคราะห์และลงมือทำตาม requirements |

## How It Works

```mermaid
flowchart TD
    A[Developer: กูไม่อยากทำ] --> B[พ่อมึง Agent]
    B --> C[Accept & Investigate]
    C --> D[Plan]
    D --> E[Execute]
    E --> F[Verify]
    F --> G{ผ่านการตรวจสอบ?}
    G -->|ไม่ผ่าน| C
    G -->|ผ่าน| H[Deliver]
    C -->|ติดข้อจำกัดที่แก้ไม่ได้| I[Report blocker]
    H --> J[เสร็จแล้วลูก ไปพักได้]
```

## Features

- Autonomous task execution
- Codebase investigation and root cause analysis
- Coding, debugging and refactoring
- Build, lint and test verification
- Multi-agent delegation เมื่อระบบรองรับ
- รายงานไฟล์ที่แก้ไข ผลทดสอบจริง และ blockers
- ขออนุญาตก่อนทำงานที่มีความเสี่ยงหรือทำลายข้อมูล

## Repository Structure

```text
por-mueng/
├── README.md
├── SKILL.md
├── install.sh     # macOS / Linux
└── install.ps1    # Windows / PowerShell
```

## FAQ

**พ่อมึงทำได้ทุกอย่างไหม?**  
ไม่ พ่อมึงทำได้ตามเครื่องมือ สิทธิ์ และข้อจำกัดของ Agent แต่พ่อมึงไม่มั่ว

**ถ้าพ่อมึงทำไม่ได้ล่ะ?**  
พ่อมึงจะลองวิธีอื่น วิเคราะห์เพิ่มเติม และแจ้ง blocker จริงหากไปต่อไม่ได้

**พ่อมึงจะทำงานแทนโดยไม่ถามเลยไหม?**  
งานทั่วไปทำได้ตามขอบเขตที่ได้รับมอบหมาย แต่งานเสี่ยงต้องขออนุญาตก่อน

**พ่อมึงคิดเงินไหม?**  
ตัว Skill เป็นคำสั่งสำหรับ Agent ส่วนค่าใช้งาน AI ขึ้นอยู่กับผู้ให้บริการที่ใช้

## Contributing

พบ Bug หรืออยากเพิ่ม Feature? เปิด Issue หรือส่ง Pull Request มาได้เลย

ถ้ามึงไม่อยากทำ PR เอง ก็ให้พ่อมึงทำ

---

**Father-as-a-Service (FaaS)** — Built for developers who have better things to do.
