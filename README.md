# Jewellery Shop

A Flutter app for browsing jewellery, checking reference metal rates, and managing a basic customer ledger (khata). Firebase and Provider connect the catalog and ledger screens to Cloud Firestore.

## App sections

| Section | What it does |
| --- | --- |
| Home | Loads jewellery products and filters them by category. |
| Metal | Uses metal prices and a USD-to-INR exchange rate to estimate INR per gram. |
| Create Khata | Creates and lists customer-ledger records in Firestore. |

The metal provider converts prices quoted per troy ounce to prices per gram, then applies the exchange rate. It estimates 22K and 18K gold from the 24K rate using purity ratios. These are reference rates, not final retail quotes.

## Run locally

Install Flutter with Dart `^3.10.7` support. Configure a development Firebase project and use test data. The metal-rate screen requires network access to the configured price and currency services.

```sh
git clone https://github.com/kanhaiyasoni2005-wq/jwellery_shop.git
cd jwellery_shop
flutter pub get
flutter run
```

`lib/features/home/` contains the catalog, `lib/features/api_fatch/` contains the rate services and UI, and `lib/features/bill_book/` contains the khata flow. `lib/bottomnavigation.dart` connects the three sections.
