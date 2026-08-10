# เปิดใช้ระบบ Owner / Admin / Viewer

1. ที่ Supabase Dashboard เปิด **SQL Editor** แล้ววางและรันเนื้อหาจาก `supabase-schema.sql` ทั้งหมด
2. ที่ **Authentication > Providers** เปิดใช้งาน Email provider
3. เปิดเว็บไซต์ กด **เข้าสู่ระบบ** แล้วสมัครบัญชีของผู้สร้าง
4. กลับมาที่ SQL Editor และรันคำสั่งบรรทัดสุดท้ายใน `supabase-schema.sql` โดยแทนอีเมลผู้สร้าง เพื่อเปลี่ยนบัญชีนั้นเป็น `owner`
5. Owner กดปุ่ม **จัดการสิทธิ์** ในเว็บไซต์ เพื่อเปลี่ยนบทบาทผู้ใช้ที่สมัครแล้วเป็น Admin หรือ Viewer

สิทธิ์มีผลที่ฐานข้อมูลด้วย Row Level Security (RLS): ผู้ชมอ่านข้อมูลได้ แต่แก้ไขไม่ได้แม้เรียก API โดยตรง. ห้ามนำ `service_role` key มาใส่ในหน้าเว็บ.
