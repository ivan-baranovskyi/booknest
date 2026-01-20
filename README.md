# BookNest – Biblioteka książek

[GitHub link]: https://github.com/ivan-baranovskyi/booknest.git

## Opis projektu

**BookNest** to natywna aplikacja mobilna stworzona w technologii **Flutter** w ramach przedmiotu  
**Budowa aplikacji mobilnych z użyciem technologii frontendowych (MP 2025/26)**.

Aplikacja umożliwia zarządzanie biblioteką książek oraz przeglądanie recenzji pobieranych z zewnętrznego REST API.

---

## Funkcjonalności aplikacji

### Funkcja natywna
- wykorzystanie **aparatu urządzenia mobilnego**
- możliwość wykonania **zdjęcia okładki książki**

### CRUD – książka
Dla każdej książki możliwe są następujące operacje:
- **Create** – dodawanie nowej książki (tytuł, opis, ocena, zdjęcie)
- **Read** – wyświetlanie listy książek
- **Delete** – usuwanie książek z listy  
*(struktura aplikacji umożliwia łatwe dodanie edycji – Update)*

### Dane książki
- tytuł
- opis
- ocena (1–5)
- zdjęcie okładki

---

## REST API

Aplikacja korzysta z zewnętrznego REST API do pobierania danych:

### Baza książek
- API: `https://jsonplaceholder.typicode.com/posts`
- dane pobierane w formacie **JSON**
- tytuł i opis książki mapowane z odpowiedzi API

### Recenzje
- API: `https://jsonplaceholder.typicode.com/comments`
- recenzje pobierane dynamicznie po wybraniu książki

Komunikacja z API odbywa się przy użyciu protokołu **HTTP (GET)**.

---

## Testowanie

Aplikacja została przetestowana manualnie na:
- emulatorze **Android (Android Studio)**
- systemie **macOS**

Zakres testów:
- działanie aparatu
- operacje CRUD
- komunikacja z REST API
- poprawność wyświetlania danych w UI

---

## Technologie

- **Flutter**
- **Dart**
- **Material Design**
- **REST API**
- **HTTP / JSON**

---

## Uruchomienie projektu

1. Zainstaluj Flutter SDK
2. Uruchom emulator Android
3. W katalogu projektu wykonaj:
   ```bash
   flutter pub get
   flutter run

