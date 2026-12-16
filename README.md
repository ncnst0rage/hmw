# Homework Sky ☁️

เว็บปฏิทินจดการบ้านแบบ static ด้วย HTML, CSS และ JavaScript

## เปิดใช้
เปิด `index.html` ในเบราว์เซอร์ หรืออัปโหลดไฟล์ทั้งหมดขึ้น GitHub แล้วเลือก **Settings → Pages → Deploy from a branch → main / (root)**

## ฟีเจอร์
- ปฏิทินภาษาไทย เปลี่ยนเดือนและกลับมาวันนี้
- แตะวันที่เพื่อเพิ่ม/แก้ไข/ลบงาน พร้อมวิชา รายละเอียด และสถานะ
- รอทำสีแดง, รอส่งสีเหลือง, ส่งแล้วสีเขียว
- บันทึกข้อมูลใน localStorage ของเบราว์เซอร์ (ไม่ซิงก์ข้ามอุปกรณ์)

สภาพอากาศแสดงตามวันที่เลือกในปฏิทิน โดยใช้พิกัดตัวเมืองลำพูน (18.58639, 99.01194) และ Open-Meteo API ต้องเชื่อมต่ออินเทอร์เน็ต


## ซิงก์ข้อมูลข้ามอุปกรณ์ด้วย Supabase

1. สร้าง Supabase project แล้วเปิด **SQL Editor** วางและรัน `supabase-schema.sql`
2. คัดลอก Project URL และ publishable key จากหน้า API Keys ไปใส่ใน `supabase-config.js`
3. อัปโหลด `supabase-config.js` และ `supabase-schema.sql` ขึ้น GitHub พร้อมไฟล์เว็บ จากนั้นเปิดเว็บแล้วเลือก **เข้าสู่ระบบเพื่อซิงก์**
4. ใช้อีเมลและรหัสผ่านบัญชีเดียวกันบนทุกอุปกรณ์

ตั้งค่า email confirmation ใน Supabase Auth ให้เหมาะกับการใช้งานจริง และห้ามนำ secret/service_role key มาใส่ในเว็บ ไฟล์ `supabase-schema.sql` เปิด Row Level Security เพื่อให้บัญชีอ่านและแก้ได้เฉพาะงานของตัวเอง
5. ใน Supabase **Authentication → URL Configuration** ตั้ง Site URL และ Redirect URL เป็น URL GitHub Pages ของเว็บ เช่น `https://ชื่อบัญชี.github.io/hmw/`

เมื่อล็อกอินบัญชีเดียวกันบนอุปกรณ์อื่น งานจะโหลดจากฐานข้อมูลและอัปเดตผ่าน Supabase Realtime
