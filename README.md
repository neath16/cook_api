# Cook API: Food Delivery Backend

Backend API សម្រាប់កម្មវិធីដឹកជញ្ជូនម្ហូប "Cook" សរសេរដោយ Dart (Dart Frog) ភ្ជាប់ MongoDB Atlas។
UI/UX រចនានៅក្នុង Figma (Project 1)។

## មុខងារ
- Auth: Register / Login (password hash ដោយ bcrypt, token JWT)
- Restaurants, Foods
- Orders
- Payments (test mode: cash, card, khqr, abapay, paypal)
- GPS Tracking: អ្នកដឹកផ្ញើទីតាំង, អតិថិជនមើលទីតាំង

## បច្ចេកវិទ្យា
Dart, Dart Frog, MongoDB Atlas (mongo_dart), bcrypt, dart_jsonwebtoken, dotenv

## រចនាសម្ព័ន្ធ
Client → routes → service → database

- routes/ : endpoints (URL)
- lib/models/ : ទម្រង់ទិន្នន័យ
- lib/services/ : business logic
- lib/database/ : ភ្ជាប់ MongoDB

## របៀប Run
1. តម្លើង Dart SDK (3.8 ឡើងទៅ)
2. រត់ `dart pub get`
3. បង្កើត file `.env` (កុំ push ទៅ GitHub) ដែលមាន 2 បន្ទាត់៖
   - `MONGO_URI=` តាមដោយ connection string ពី MongoDB Atlas
   - `JWT_SECRET=` តាមដោយអក្សរសម្ងាត់ណាមួយ
4. រត់ `dart_frog dev` រួចបើក http://localhost:8080

## Endpoints
| Method | URL | ការពិពណ៌នា |
|---|---|---|
| POST | /auth/register | បង្កើតគណនី |
| POST | /auth/login | ចូលគណនី ទទួល token |
| GET | /auth/me | ពិនិត្យ token (Header: Authorization: Bearer TOKEN) |
| GET, POST | /restaurants | បញ្ជី / បង្កើតភោជនីយដ្ឋាន |
| GET, POST | /foods | បញ្ជី / បង្កើតមុខម្ហូប |
| GET, POST | /orders | បញ្ជី / បង្កើត order |
| GET, POST | /payments | បញ្ជី / ទូទាត់ (test mode) |
| PUT | /tracking/{orderId} | អ្នកដឹកផ្ញើទីតាំង (lat, lng) |
| GET | /tracking/{orderId} | មើលទីតាំងចុងក្រោយ |

## ស្ថានភាព
**ធ្វើរួច:** Auth, Restaurants, Foods, Orders, Payments (test mode), GPS Tracking, MongoDB Atlas។

**ផែនការបន្ទាប់ (មិនទាន់ធ្វើ):**
- ការពារ routes ផ្សេងដោយ token (middleware)
- Payment ពិត (ABA PayWay / KHQR / PayPal Sandbox) ឥឡូវជា test mode
- Microservice: បំបែក Payment ឬ Tracking ជា service ដាច់ដោយឡែក
- Deploy ទៅ Cloud (Render / Railway / Cloud Run)
- Dev/Ops: GitHub Actions (CI) និង Docker

## ចំណាំសុវត្ថិភាព
IP Access List របស់ Atlas កំណត់ 0.0.0.0/0 សម្រាប់ការអភិវឌ្ឍន៍ប៉ុណ្ណោះ។