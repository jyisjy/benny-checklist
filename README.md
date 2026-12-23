# BENNY Checklist Before Opening

หน้าเว็บไทม์ไลน์และเช็กลิสต์ก่อนเปิดร้าน BENNY (เปิดร้าน 1 มี.ค. 2570)

- `index.html` หน้าเว็บทั้งหมด ไม่ต้อง build
- `config.js` ค่าเชื่อม Supabase สำหรับเก็บการติ๊กร่วมกัน
- `supabase.sql` สร้างตาราง `ticks` รันครั้งเดียวใน Supabase

## Deploy บน Vercel
1. vercel.com → Add New → Project → Import `jyisjy/benny-checklist`
2. Framework Preset: Other, ไม่ต้องตั้ง build command แล้วกด Deploy
3. หลังจากนั้นทุกครั้งที่มีโค้ดใหม่ใน `main` เว็บจะอัปเดตเอง

## หน้าอื่น
- `shop/index.html` โมเดล 3D ร้านในสี BENNY เปิดที่ `/shop`
