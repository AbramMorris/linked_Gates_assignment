# Product Listing App

A simple and clean Flutter application that fetches and displays a list of products from a remote API.

## 🌟 Project Overview
This app displays a product catalog using a responsive grid. It is built with a focus on clean code and maintainability using:
- **Clean Architecture:** Organized code structure for better scaling.
- **MVVM Pattern:** Separates the UI from the business logic.
- **Provider:** Simple and efficient state management.

---

## 📁 Project Structure
The project is organized into clear folders:
- **core/**: Shared items like theme, error handling, and network setup.
- **features/products/**: All product-related logic divided into:
  - **domain**: Core logic and entities.
  - **data**: API calls and repositories.
  - **presentation**: UI screens, providers, and widgets.

---

## 🛠️ Key Libraries
- **Provider:** Manages the app state.
- **GetIt:** Handles dependency injection.
- **Http:** For network requests.
- **Cached Network Image:** For fast image loading and caching.
- **Shimmer:** For smooth loading animations.

---

## 🚀 How to Run
1. **Clone the project:**
   ```bash
   git clone <repository-url>
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run the app:**
   ```bash
   flutter run
   ```

---

## 🛡️ Error Handling
The app automatically handles common issues like:
- No internet connection.
- Server errors.
- Data loading timeouts.
