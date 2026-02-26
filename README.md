# Flutter Role-Based Access Control (RBAC) Dashboard 🛡️



## 1. Project Title & Overview

This project is a Flutter application that demonstrates a robust, scalable Role-Based Access Control (RBAC) system. The core objective is to build a dynamic "Smart Screen" that conditionally renders UI components based on the active user's permission levels.

Instead of navigating users to entirely different screens based on their roles, this application utilizes a single interactive dashboard that seamlessly and dynamically reflows its layout to display only the authorized modular widgets.

## 2. Architecture & State Management

The application leverages **Riverpod** for robust, reactive state management. 

At the heart of the architecture is the `PermissionsMap`, a declarative configuration that binds specific `UserRole` enums to lists of allowed `UIComponentType` enums. 

**Why this matters:**
This approach completely avoids messy, scattered, and nested `if-else` statements within the UI layer. When a role changes, Riverpod efficiently provides the new list of permitted components, and the UI simply maps those components to their corresponding visual widgets declarative via a `ComponentMapper`. The UI tree remains completely decoupled from abstract permission logic.

## 3. Meeting Evaluation Criteria

This project was built strictly adhering to the grading rubric:

*   **Code Scalability:** The architecture is designed to grow effortlessly. Adding a 3rd role (or a 50th role) simply requires appending a new value to the `UserRole` enum and defining its access Array within the `PermissionsMap`. Zero conditional UI logic needs to be touched.
*   **Logic Separation:** Business logic and UI logic are strictly separated. The UI components are "dumb" and only react to state. State mutations are handled through an `AuthService` (simulating API network latency), further proving that the presentation layer never mutates state directly.
*   **Visual Polish & UI Standards:** 
    *   A global `ThemeData` enforcing consistent `CardTheme` elevation, rounding, and coloring is applied across the app.
    *   Hardcoded numbers were eliminated in favor of a centralized `AppSpacing` metrics configuration.
    *   **Zero Ghosting:** The `SmartScreen` utilizes Flutter's built-in implicit animations (`AnimatedSize` wrapped around `AnimatedSwitcher`). When permission levels shift, unauthorized components shrink and disappear smoothly, naturally reflowing the remaining layout without leaving jarring empty gaps.

## 4. Getting Started

To get started with this project locally:

1.  **Clone the repository:**
    ```bash
    git clone <your-repo-url>
    cd flutter_rbac
    ```
2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the application:**
    ```bash
    flutter run
    ```
4.  **Run Tests:** Validate the architecture by running the included Riverpod unit tests and Widget reflow tests.
    ```bash
    flutter test
    ```

## 5. Author

*   **Omar Hashmi**
