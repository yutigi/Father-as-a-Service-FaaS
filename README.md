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

## Quick Start

1. ดาวน์โหลด [SKILL.md](./SKILL.md)
2. นำไฟล์ไปไว้ในโฟลเดอร์ Skills ของ Coding Agent ที่รองรับรูปแบบ SKILL.md โดยใช้ชื่อโฟลเดอร์ `por-mueng`
3. เปิด Agent ในโปรเจกต์ที่ต้องการทำงาน แล้วเรียกใช้ Skill ตามวิธีที่ Agent รองรับ

```text
/พ่อมึง แก้ bug ทั้งหมดใน authentication module
```

หรือเรียกด้วยชื่อทางเทคนิค `por-mueng` หาก Agent ไม่รองรับ alias ภาษาไทย

> การรองรับ `/พ่อมึง` และ `$พ่อมึง` ขึ้นอยู่กับ Agent และการตั้งค่า alias ของแต่ละระบบ ยังไม่ได้ทดสอบความเข้ากันได้จริง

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
└── SKILL.md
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
