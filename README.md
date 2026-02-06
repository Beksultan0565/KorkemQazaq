# korkemqazaq

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
# Korkem Qazaq - Қазақстан саяхат қосымшасы 🇰🇿

Қазақстанның көрікті жерлерін зерттеуге арналған заманауи мобильді қосымша.

## 🌟 Мүмкіндіктер

### ✅ Дайын функционал:
- 🔐 **Аутентификация**: Тіркелу, кіру, шығу (PostgreSQL + bcrypt)
- 👤 **Профиль басқару**: Аты, email өзгерту
- 🔒 **Қауіпсіздік**: Құпия сөзді өзгерту
- ⚙️ **Баптаулар**: 
  - Хабарландырулар (Push, Email)
  - Түнгі режим
  - Тіл таңдау (Қазақша, Русский, English)
  - Биометрия
- 🗑️ **Аккаунтты жою**: Толық деректерді өшіру
- 🏨 **Қызметтер**: Қонақүйлер, мейрамханалар, көлік, гидтер
- 📸 **Галерея**: Фотолар көру
- ❤️ **Таңдаулы**: Сүйікті орындар
- 🎨 **Заманауи дизайн**: Gradient, анимациялар, өте әдемі UI

## 📋 Талаптар

### Backend:
- Node.js (v16+)
- PostgreSQL (v12+)
- npm немесе yarn

### Frontend:
- Flutter (v3.0+)
- Dart (v3.0+)
- Android Studio немесе VS Code

## 🚀 Орнату

### 1️⃣ PostgreSQL орнату және баптау

#### Windows:
```bash
# PostgreSQL орнатыңыз: https://www.postgresql.org/download/windows/
# pgAdmin арқылы немесе командалық жолмен:

psql -U postgres
CREATE DATABASE korkem_kaz;
\q
```

#### macOS:
```bash
brew install postgresql
brew services start postgresql
createdb korkem_kaz
```

#### Linux:
```bash
sudo apt update
sudo apt install postgresql postgresql-contrib
sudo systemctl start postgresql
sudo -u postgres createdb korkem_kaz
```

### 2️⃣ Backend орнату

```bash
# Жоба папкасына өтіңіз
cd your-project-folder

# Node.js пакеттерін орнатыңыз
npm install express cors pg bcryptjs jsonwebtoken

# Серверді іске қосыңыз
node server.js
```

Сервер `http://localhost:8080` адресінде іске қосылады.

### 3️⃣ Flutter орнату

```bash
# Flutter пакеттерін орнатыңыз
flutter pub get

# Android эмуляторын іске қосыңыз немесе құрылғыны қосыңыз
flutter run
```

## 🗄️ База дерекқоры құрылымы

```sql
CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username TEXT UNIQUE NOT NULL,
  email TEXT,
  password TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

## 🔧 Конфигурация

### Backend (.env немесе environment переменные):
```env
PGUSER=postgres
PGHOST=127.0.0.1
PGDATABASE=korkem_kaz
PGPASSWORD=your_password
PGPORT=5432
PORT=8080
JWT_SECRET=your-secret-key
```

### Frontend (login.dart):
```dart
const String baseUrl = 'http://localhost:8080';
// Немесе нақты IP: 'http://192.168.1.100:8080'
```

## 📡 API Endpoints

| Method | Endpoint | Сипаттама |
|--------|----------|-----------|
| POST | `/register` | Жаңа пайдаланушы тіркеу |
| POST | `/login` | Жүйеге кіру |
| POST | `/update-profile` | Профильді жаңарту |
| POST | `/change-password` | Құпия сөзді өзгерту |
| POST | `/delete-account` | Аккаунтты жою |
| GET | `/users` | Барлық пайдаланушылар (тестілеу) |
| GET | `/health` | Сервер статусын тексеру |

### Мысалдар:

#### Тіркелу:
```bash
curl -X POST http://localhost:8080/register \
  -H "Content-Type: application/json" \
  -d '{"email": "test@example.com", "password": "123456"}'
```

#### Кіру:
```bash
curl -X POST http://localhost:8080/login \
  -H "Content-Type: application/json" \
  -d '{"email": "test@example.com", "password": "123456"}'
```

## 📱 Скриншоттар

### Басты бет:
- 🎨 Gradient header
- 🔍 Іздеу панелі
- 📊 Категориялар
- 🖼️ Танымал орындар (slider)
- 🏨 Қызметтер (қонақүй, мейрамхана, көлік, гид)

### Баптаулар беті:
- 👤 Профиль өңдеу
- 🔒 Құпия сөз өзгерту
- 🔔 Хабарландырулар
- 🌙 Түнгі режим
- 🌐 Тіл
- 🔐 Биометрия
- 🗑️ Аккаунтты жою

## 🛠️ Технологиялар

### Frontend:
- Flutter 3.0+
- Dart 3.0+
- Material Design 3
- Custom animations
- HTTP requests
- SharedPreferences
- Image Picker

### Backend:
- Node.js + Express
- PostgreSQL
- bcryptjs (password hashing)
- JWT (authentication)
- CORS

## 🐛 Жиі кездесетін қателер

### ❌ "Желі қатесі"
**Шешім**: 
1. Серверді тексеріңіз: `http://localhost:8080/health`
2. IP адресті өзгертіңіз (Android эмуляторда `10.0.2.2:8080`)
3. Firewall-ды тексеріңіз

### ❌ "Пользователь уже существует"
**Шешім**: Басқа email пайдаланыңыз немесе базадан өшіріңіз:
```sql
DELETE FROM users WHERE email = 'test@example.com';
```

### ❌ "Database connection failed"
**Шешім**:
1. PostgreSQL іске қосылғанын тексеріңіз
2. База дерекқоры бар екенін тексеріңіз: `psql -U postgres -d korkem_kaz`
3. Құпия сөзді тексеріңіз

## 📝 Келешек жоспарлар

- [ ] Картадағы орындарды көрсету
- [ ] Іздеу функциясы
- [ ] Фильтрлеу (бағасы, рейтинг, аймақ)
- [ ] Пікір жазу және бағалау
- [ ] Әлеуметтік желілермен байланыстыру
- [ ] Офлайн режим
- [ ] Push хабарламалар

## 👨‍💻 Әзірлеушіге

Сұрақтарыңыз болса немесе көмек керек болса, issue ашыңыз!

## 📄 Лицензия

MIT License

---

**Жасалды ❤️ пен Қазақстан үшін**