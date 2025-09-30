# Food_app
🍽️ Elite Eats: High-Fidelity Flutter Food Ordering Application Elite Eats is a demonstration of world-class Flutter UI/UX built on Clean Architecture (BLoC) principles. It features dynamic screen transitions, sticky interactive tabs, and robust data handling via Dio and Retrofit, setting the standard for premium mobile commerce applications

This project was built as a demonstration of superior Flutter UI design, featuring dynamic scrolling effects, interactive elements, and robust state synchronization across all screens.



🏗️ Architecture Overview
This application follows a Clean Architecture approach to separate concerns and improve testability and scalability:

Domain Layer (Entities): Contains the core business logic and models (MenuItem, Restaurant, CartItem). All UI components consume objects from this layer.

Data Layer (Models & Data Sources): Handles external data using Dio as the underlying HTTP client and Retrofit for generating type-safe API service interfaces. Includes MenuItemModel for JSON parsing and mapping.

Presentation Layer (BLoC & Widgets): Manages the application state (CartBloc, MenuBloc, RestaurantBloc) and the entire user interface (all pages and custom widgets).

🖥️ Screens Details
1. RestaurantsPage (/)
The landing screen where users browse available restaurants.

Design: Dynamic, collapsible header with a prominent title.

Interaction: Sticky search bar remains visible during scroll for constant accessibility.

Data: Displays restaurant image, name, cuisine category, and rating in elite-styled cards.

2. MenuPage (/menu)
The primary food browsing screen.

Design: Uses CustomScrollView for a fluid, dynamic look.

Header: Parallax effect on the restaurant image in the header.

Navigation: Sticky TabBar dynamically generated from the unique categories available in the menu data (Featured, Appetizers, Main Dishes, etc.), making navigation highly efficient.

Items: NewMenuCard displays a large item image, price, and description alongside a minimalist, circle-shaped + button for immediate adding to the cart.

3. CartPage (/cart)
The review and adjustment screen before checkout.

Design: Elevated item cards provide a physical sense of the order items.

Interaction: Features a highly visual Quantity Stepper (+/-) per item, allowing users to adjust quantities quickly without navigating back to the menu.

Footer: A sticky, elevated _CartSummary panel displays the current total and the main "Proceed to Checkout" call to action.

4. CheckoutPage (/checkout)
The final confirmation and payment screen.

Design: Focuses on security and clarity. Uses distinct Card widgets to segment information.

Sections: Dedicated sections for Delivery Address and Payment Method selection (using radio buttons).

Breakdown: Detailed final price summary (Subtotal, Delivery Fee, Service Tax, Grand Total).

Button: Secure, prominent "Place Order" button that explicitly states the final payable amount, emphasizing trustworthiness.

🛠️ Installation and Setup
Clone the repository:

git clone [https://github.com/Alifb3101/Food_app]

Get dependencies:

flutter pub get


![WhatsApp Image 2025-09-30 at 10 34 47 PM (1)](https://github.com/user-attachments/assets/129a00a8-b900-46ea-8585-2c2d91ba12e5)
![WhatsApp Image 2025-09-30 at 10 34 48 PM (3)](https://github.com/user-attachments/assets/aa51f012-2ad1-4d44-963e-ce95ffab5785)
![WhatsApp Image 2025-09-30 at 10 34 48 PM (2)](https://github.com/user-attachments/assets/3d71a42e-bdb1-4e11-b421-ad79709d18ae)
![WhatsApp Image 2025-09-30 at 10 34 48 PM (1)](https://github.com/user-attachments/assets/bb9ad89f-104a-4ee7-86de-b559d0e2c477)
![WhatsApp Image 2025-09-30 at 10 34 47 PM](https://github.com/user-attachments/assets/661a2847-952d-415f-81c6-97542b592033)

Run the application:

flutter run



📦 Core Dependencies
flutter_bloc: State management for predictable and scalable application flow.

equatable: Simplifying value comparison for entities and BLoC states.

dio: Powerful HTTP client for network operations (Data Layer).

retrofit & retrofit_generator: Code generation for creating type-safe API services (Data Layer).

material: Utilized for the advanced UI widgets (SliverAppBar, TabBar, CustomScrollView).

Note: This is a conceptual UI/Architecture project. The network layer infrastructure is built with Dio and Retrofit, but API calls are currently simulated for demonstration purposes.

