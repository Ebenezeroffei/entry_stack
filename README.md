
# EntryStack 

**The ultimate foundation for event creation, ticketing, and attendance tracking.**

EntryStack is a modern, full-stack solution designed for seamless event management. Whether you're hosting a small workshop or a large-scale conference, EntryStack provides the tools to build your event, manage participants, and track real-time attendance with a robust check-in/check-out system.

## 🚀 Features

* **Event Creation:** Intuitive dashboard to launch and manage events.
* **Smart Ticketing:** Secure digital ticket generation for participants.
* **Attendance Tracking:** High-speed QR-based Check-In and Check-Out system.
* **Real-time Analytics:** Monitor guest arrival rates and capacity.
* **Cross-Platform:** Beautiful mobile experience built with Flutter.

---

## 🛠 Tech Stack

* **Frontend:** [Flutter](https://flutter.dev/) (Mobile iOS/Android)
* **Backend:** [Django](https://www.djangoproject.com/) & [Django REST Framework](https://www.django-rest-framework.org/)
* **Database:** PostgreSQL (Recommended) / SQLite (Development)
* **Authentication:** JWT (JSON Web Tokens)

---

## ⚙️ Getting Started

### Prerequisites

* [Flutter SDK](https://docs.flutter.dev/get-started/install) (Stable channel)
* [Python 3.10+](https://www.python.org/downloads/)
* [Git](https://git-scm.com/)

### 1. Backend Setup (Django)

1. **Clone the repository:**
```bash
git clone https://github.com/Ebenezeroffei/entry_stack.git
cd entry-stack/entry_stack_be

```


2. **Create and activate a virtual environment:**
```bash
python -m env venv
# On MacOS or Linux
source env/bin/activate  

# On Windows: 
env\Scripts\activate

```


3. **Install dependencies:**
```bash
pip install -r requirements.txt
```


4. **Run Migrations:**
```bash
python manage.py migrate
```


5. **Start the server:**
```bash
python manage.py runserver
```


*The API will be live at `http://127.0.0.1:8000/*`

### 2. Frontend Setup (Flutter)

1. **Navigate to the mobile directory:**
```bash
cd entry_stack_fe
```


2. **Fetch packages:**
```bash
flutter pub get
```


3. **Configure Environment:**
Update your API base URL  by creating a `.env` file and copying the contents from the `.env-example` to point to your machine's local IP address or `10.0.2.2` (for Android Emulators).
1. **Run the app:**
```bash
flutter run
```



---

## 📦 Building for Production

### Android

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ios --release
```

### Django (Collect Static)

```bash
python manage.py collectstatic
```

---

## 🤝 Contributing

1. Fork the Project.
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`).
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`).
4. Push to the Branch (`git push origin feature/AmazingFeature`).
5. Open a Pull Request.

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.
