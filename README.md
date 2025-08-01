# Smart Expense & Budget Tracker for Students

A holistic Flutter application designed to help students manage their personal finances, track expenses, set budgets, and visualize spending habits—all with a beautiful, modern UI and offline-first experience.

---

## Table of Contents

- [Key Features ✨](#key-features-)
- [How It Works](#how-it-works)
- [Screenshots](#screenshots)
- [Installation](#installation)
- [Technology Stack](#technology-stack)
- [Getting Started for Developers](#getting-started-for-developers)
- [Contributing](#contributing)
- [License](#license)

---

## Key Features ✨

- **Expense Logging & Categorization:**  
  Manually enter expenses, categorize them, and view recent transactions with search and filter options.

- **Budget Setting & Alerts:**  
  Define monthly budgets, receive notifications for overspending, and view reminders.

- **Saving Goals & Reminders:**  
  Track your savings progress and goals visually.

- **Reports & Graphs:**  
  Visualize your spending habits with pie charts and download reports as PDF or Excel.

- **Offline Storage:**  
  All data is stored locally using SQLite for privacy and offline access.

- **Authentication:**  
  Simple sign-up and login screens with session management.

- **Modern UI & Animations:**  
  Beautiful, student-friendly design with Lottie animations, icons, and smooth transitions.

---

## How It Works

- **Authentication:**  
  Users sign up or log in to access their personal dashboard. Session is managed locally.

- **Home Tab:**  
  Displays a search bar, filter chips (Latest, Oldest, All), and a list of recent expenses. Users can quickly view and search their transactions.

- **Expenses Tab:**  
  Allows users to add new expenses, categorize them, and view all transactions.

- **Budget Tab:**  
  Shows the current monthly budget, notifications for overspending, and a savings goal tracker with progress bars.

- **Reports Tab:**  
  Presents a pie chart of spending categories and options to download reports (design only).

- **Settings Tab:**  
  Users can switch between dark/light themes, send feedback, and log out.

---

## Screenshots

<img width="507" height="1039" alt="image" src="https://github.com/user-attachments/assets/2440e477-42c6-4db7-beb5-548c6191a76d" />
<img width="510" height="1020" alt="image" src="https://github.com/user-attachments/assets/5799b635-93b3-4421-8c7e-ed84d06a183e" />
<img width="476" height="973" alt="image" src="https://github.com/user-attachments/assets/dbda924d-e080-47be-a631-ea2e4482a56c" />
<img width="470" height="995" alt="image" src="https://github.com/user-attachments/assets/741a73d3-daf9-4615-8fc7-8b32f8c6ea5c" />
<img width="470" height="1020" alt="image" src="https://github.com/user-attachments/assets/cbd25899-f8ad-49f7-8c81-d68907885166" />
<img width="467" height="998" alt="image" src="https://github.com/user-attachments/assets/bf46dd27-c247-4624-868a-1e0e413e10db" />
<img width="489" height="1042" alt="image" src="https://github.com/user-attachments/assets/d761f3ad-517a-4fd0-90db-bbe8c6cd90cd" />




## Installation

1. **Clone the repository:**
   ```
   git clone https://github.com/yourusername/smart_expense_tracker.git
   cd smart_expense_tracker
   ```

2. **Install dependencies:**
   ```
   flutter pub get
   ```

3. **Run the app:**
   ```
   flutter run
   ```

4. **(Optional) Add your own Lottie animations and icons to the `assets/` folder.**

---

## Technology Stack

- **Flutter** (UI framework)
- **Dart** (Programming language)
- **sqflite** (Local database)
- **shared_preferences** (Session management)
- **fl_chart** (Charts and graphs)
- **lottie** (Animations)

---

## Getting Started for Developers

- All main screens are in the `lib/screens/` directory.
- Models are in `lib/models/`.
- Services (e.g., database helpers) are in `lib/services/`.
- UI widgets and themes are customizable for your needs.
- To add new features, follow the existing folder and code structure.

---

## Contributing

Contributions are welcome!  
Please fork the repository, create a pull request, and describe your changes.

---

## License

This project is licensed under the MIT License.

---

**Smart Expense & Budget Tracker**  
_Designed for students. Built
