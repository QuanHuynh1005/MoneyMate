# MoneyMate -- Functional Requirements Document (FRD)

**Version:** 2.0\
**Status:** Draft -- Retrospective / Reverse-engineered Portfolio
Project\
**Baseline date:** 01/12/2026

> This FRD documents behavior observed in the inspected Flutter source
> code. It is not a record of formal requirement elicitation,
> stakeholder approval, or completed UAT. Any proposed improvements are
> labeled as open issues rather than current functionality.

## 1. Purpose and System Overview

MoneyMate is a Flutter mobile application for manual personal income and
expense tracking. Firebase Authentication manages user authentication.
Client services read and write user records under `users/{uid}/...` in
Cloud Firestore.

### 1.1 Actors

-   **Guest:** unauthenticated user who can access authentication
    screens.
-   **Registered User:** authenticated user who can access MoneyMate
    modules.
-   **Project Author / BA / Developer / Tester perspectives:** portfolio
    roles, not application actors.

### 1.2 Main Modules

Authentication, Dashboard, Transactions, Wallets, Categories, Budgets,
Statistics, Notifications and Profile.

## 2. Authentication

### FR-AUTH-01 -- Register

**Actor:** Guest\
**Inputs:** display name, email, password, confirm password\
**Validation observed:** - Name is required. - Email is required and
must match the app's basic email pattern. - Password must contain at
least 6 characters. - Confirm password is required and must match
password. **Main flow:** Guest opens Register, enters fields, submits;
app creates Firebase Auth account, sets display name and reloads user;
success feedback is shown.\
**Alternate/error flow:** Duplicate email, invalid email, weak password
and network errors are mapped to user-facing messages.\
**Postcondition:** Firebase Auth account exists if creation succeeds. No
Firestore profile document creation was observed in the inspected flow.

### FR-AUTH-02 -- Login

**Inputs:** email, password\
**Validation:** required email/password; email checked by basic
pattern.\
**Main flow:** submit credentials; Firebase sign-in; auth state listener
routes to Dashboard.\
**Error handling:** user-not-found, wrong-password, invalid-credential,
invalid-email, disabled account, too-many-requests and network error are
handled with messages.\
**Note:** login form does not enforce a minimum password length.

### FR-AUTH-03 -- Forgot Password

**Input:** email\
**Validation:** required and basic email pattern.\
**Main flow:** request Firebase password-reset email; app displays a
generic message that does not confirm whether the email exists; screen
returns/pops.\
**Error handling:** network-specific and general error messages.

### FR-AUTH-04 -- Logout

**Main flow:** user selects logout and confirms where confirmation is
provided; app calls Firebase signOut; AuthWrapper observes
unauthenticated state and routes to Login.

## 3. Dashboard

### FR-DASH-01 -- View Dashboard

**Data displayed:** - Total income from all income transactions. - Total
expense from expense transactions. - Net balance = income − expense. -
Latest three transactions from the date-descending transaction stream. -
Quick actions: Add Income, Add Expense, Statistics. - Unread
notification count; display capped at `99+`.

**Navigation:** bottom navigation provides Home, Transactions,
Categories, Wallets, Budgets and Statistics. Notifications and Profile
are accessed through AppBar actions on the home screen.

**States:** loading, error, and no recent transactions are handled.

**Calculation note:** dashboard net balance excludes wallet initial
balances; it is not the same calculation as total wallet balance.

## 4. Transaction Management

### FR-TRANS-01 -- Create Transaction

**Inputs:** type, title, amount, category, wallet, date, optional note.\
**Defaults:** type is expense unless supplied by quick action; date
defaults to current date.\
**Validation:** - Title must not be empty after trimming. - Amount must
parse and be greater than zero. - Type must be income or expense. -
Category list is filtered by selected type; category is required. -
Wallet is required; if no wallet/category exists, user is prompted to
create one. - Date picker range: 2000 through 2100. **Main flow:** user
enters fields and saves; service validates and writes transaction;
success snackbar and screen pop.\
**Error flow:** validation/service error shown to user; form remains
available.

### FR-TRANS-02 -- View Transactions

Displays transactions ordered by transaction date descending. Includes
loading, error, empty and no-match states.

### FR-TRANS-03 -- Edit Transaction

Existing values are populated in the form. User may edit transaction
fields and save. Service validates and updates the document.

**Observed technical behavior:** transaction serialization sets
`createdAt` to a server timestamp on update; this may overwrite the
original creation timestamp.

### FR-TRANS-04 -- Delete Transaction

User selects delete and confirms. Service deletes the selected
transaction by ID. Success/error feedback is shown.

### FR-TRANS-05 -- Search Transactions

Search is case-insensitive and checks title, note and category. Search
is applied on Search button or keyboard submit, not on every keystroke.

### FR-TRANS-06 -- Filter Transactions

Filters include: - Type: All / Income / Expense. - Category: All or a
category present in transaction data. - Date range: selected start and
end dates; end date is inclusive through end-of-day.

Filters are combined with AND logic.

### FR-TRANS-07 -- Clear Filters

Clear action resets search query, type, category and date range.

### FR-TRANS-08 -- Transaction Summary

Income and expense summary totals on the Transactions screen are
calculated from all transactions, not only the filtered result set.

### FR-TRANS-09 -- Transaction Validation and States

The screen/service provide validation, loading and error feedback.
Amount must be greater than zero; title must be non-empty; type must be
income/expense.

## 5. Wallet Management

### FR-WALLET-01 -- View Wallets

Wallet list is ordered by name. Screen displays wallet count and total
wallet balance.

### FR-WALLET-02 -- Create Wallet

**Inputs:** name, initial balance, type, color (preset).\
**Validation:** name non-empty; initial balance \>= 0; type one of
`cash`, `bank`, `e_wallet`, `other`; name unique case-insensitively
within user wallets.\
The UI uses a default wallet icon; icon selection is not exposed.

### FR-WALLET-03 -- Edit Wallet

User can edit name, type, initial balance and preset color. Same
validation and duplicate-name check apply, excluding the current wallet.

### FR-WALLET-04 -- Delete Wallet

UI asks for confirmation. If any transaction references the wallet ID,
deletion is blocked and user is asked to move/delete linked transactions
first. Otherwise wallet is deleted.

### FR-WALLET-05 -- Calculate Wallet Balance

For each wallet:

`Wallet balance = initial balance + linked income − linked expenses`

Transactions are linked through `walletId`. Total wallet balance is the
sum of calculated wallet balances. Negative wallet balance is displayed
in red.

**Note:** the UI protects deletion, but the service method itself does
not enforce linked-transaction protection.

## 6. Category Management

### FR-CAT-01 -- View and Filter Categories

Categories are sorted by name and separated into Income and Expense
tabs.

### FR-CAT-02 -- Create Category

**Inputs:** name and selected type (income/expense).\
**Validation:** name required, maximum 30 characters in the UI;
duplicate names are checked case-insensitively within the same type.\
Icon and color use defaults; user does not choose them in the current
screen.

### FR-CAT-03 -- Edit Category

User may edit category name. Type remains unchanged. Duplicate check
excludes the current category.

### FR-CAT-04 -- Delete Category

Confirmation is shown, then category is deleted.

**Observed limitation:** screen/service do not check or migrate
transactions and budgets referencing the category name. Deleting or
renaming a category may leave historical records or budget matching
inconsistent.

## 7. Budget Management

### FR-BUD-01 -- View Budgets

Budget list shows category, month, spent amount, limit, progress and
remaining/exceeded amount. Budget data is ordered by month descending
then category ascending.

### FR-BUD-02 -- Create Budget

**Inputs:** expense category, limit amount, month.\
**Defaults:** current month (`YYYY-MM`).\
**Validation:** expense category must exist; limit \> 0; month must
match `YYYY-MM`; duplicate category/month is checked.\
Month picker range: 2020--2100.

### FR-BUD-03 -- Edit Budget

User can update category, limit and month. Same validation applies;
duplicate check excludes current budget.

### FR-BUD-04 -- Delete Budget

Confirmation is shown, then budget is deleted.

### FR-BUD-05 -- Calculate Budget Spending

Spent amount is the sum of expense transactions where: - transaction
category name equals budget category name; and - transaction date
year/month equals budget month.

`Remaining = limit − spent`\
`Progress = spent / limit`, clamped to 0--100% for progress bar.

When spent exceeds limit, exceeded amount is shown in red.

### FR-BUD-06 -- Generate Budget Notifications

When the budget screen checks updated budget/transaction data: - At 80%
or more, create a warning notification. - At 100% or more, create a
danger notification. - Fixed notification IDs are used to avoid creating
the same threshold notification repeatedly.

**Limitations observed:** - Alert checking is driven by the budget
screen/data changes, not a background job. - Existing fixed-ID
notifications are not recreated if spending falls below and later
crosses the threshold again. - Notification screen treats `exceeded` as
red but budget uses `danger`; this causes inconsistent severity
display. - The notification-check signature does not include category
name or month.

## 8. Statistics

### FR-STAT-01 -- Select Month

Defaults to current month. Previous/next month arrows change the
selected month without a fixed limit.

### FR-STAT-02 -- Monthly Summary

Displays total income, total expense and net amount for transactions in
selected month.

`Net = income − expense`

### FR-STAT-03 -- Expense by Category

Expense transactions are grouped by category name and sorted from
highest to lowest amount. Each category displays amount and percentage
of total expense.

`Category share = category expense / total expense`

### FR-STAT-04 -- Income/Expense Comparison

Displays two progress bars comparing income and expense relative to the
larger of the two values for the selected month.

**Not implemented in inspected screen:** wallet filter, arbitrary date
range, previous-month comparison, export, forecasting.

## 9. Notifications

### FR-NOTI-01 -- View Notifications

Displays notifications ordered by creation time descending. Shows title,
message, date/time and read/unread styling. If createdAt is null,
displays "Vừa xong".

### FR-NOTI-02 -- Mark One as Read

Tapping an unread notification updates its `isRead` state. Already-read
notifications are not updated.

### FR-NOTI-03 -- Mark All as Read

"Đọc tất cả" updates all unread notifications. Success/error feedback is
shown.

### FR-NOTI-04 -- Delete Notification

Swipe left deletes the notification. No confirmation dialog is shown
before deletion.

### FR-NOTI-05 -- Unread Count

Notification service provides an unread count stream used by the
dashboard badge.

Notifications are stored in-app; OS push notifications were not
observed.

## 10. Profile

### FR-PRO-01 -- View Profile

Displays Firebase Auth display name and email, with fallback text if
missing.

### FR-PRO-02 -- Edit Display Name

Name is trimmed, required and limited to 40 characters. Update uses
Firebase Auth `updateDisplayName` and reloads the user.

### FR-PRO-03 -- Request Password Reset

Sends password reset email to the current user's email. Handles missing
email, network and general errors.

### FR-PRO-04 -- Logout

Confirmation is shown, then Firebase signOut; auth-state routing returns
user to Login.

### FR-PRO-05 -- About MoneyMate

Displays static app information.

**Not observed:** change email, delete account, avatar upload or email
verification flow.

## 11. Data Dictionary (High-Level)

  -----------------------------------------------------------------------
  Entity                              Fields observed
  ----------------------------------- -----------------------------------
  Transaction                         id, title, amount, type, category,
                                      note, date, walletId, createdAt

  Wallet                              id, name, type, initialBalance,
                                      iconCodePoint, colorValue,
                                      createdAt

  Category                            id, name, type, iconCodePoint,
                                      colorValue, createdAt

  Budget                              id, category, limitAmount, month,
                                      createdAt

  Notification                        id, title, message, type, budgetId,
                                      isRead, createdAt
  -----------------------------------------------------------------------

Data is scoped in service code to the authenticated user's UID. Exact
deployed security enforcement is unverified.

## 12. Non-Functional Requirements / Quality Notes

The following are **proposed quality expectations**, not measured or
formally approved requirements.

  -----------------------------------------------------------------------
  ID                      Quality area            Expected behavior /
                                                  verification needed
  ----------------------- ----------------------- -----------------------
  NFR-01                  Usability               Forms provide clear
                                                  validation and feedback

  NFR-02                  Performance             Common screens should
                                                  load within an
                                                  acceptable time; no
                                                  benchmark measured

  NFR-03                  Security                Verify deployed
                                                  Firestore rules prevent
                                                  cross-user access

  NFR-04                  Data integrity          Validate inputs and
                                                  protect references
                                                  between transactions,
                                                  wallets and categories

  NFR-05                  Compatibility           Verify on supported
                                                  Android devices and
                                                  screen sizes

  NFR-06                  Maintainability         Keep
                                                  model/service/screen
                                                  responsibilities
                                                  separated

  NFR-07                  Reliability             Handle Firebase/network
                                                  errors without
                                                  crashing; test coverage
                                                  currently minimal
  -----------------------------------------------------------------------

## 13. Security and Open Verification

### SEC-01 -- User Data Isolation (Expected)

A registered user must only read/write their own financial records.

**Current evidence:** service paths include
`users/{currentUser.uid}/...`.\
**Not verified:** deployed Firestore Security Rules. No local
`firestore.rules` file was found in the inspected project. Client-side
UID paths alone do not enforce security.

## 14. Requirement Traceability

  BRD requirement   FRD coverage
  ----------------- -------------------------------
  BR-01             FR-AUTH-01..04
  BR-02             FR-TRANS-01..09
  BR-03             FR-WALLET-01..05
  BR-04             FR-CAT-01..04
  BR-05             FR-BUD-01..06
  BR-06             FR-DASH-01
  BR-07             FR-STAT-01..04
  BR-08             FR-NOTI-01..05
  BR-09             FR-PRO-01..05
  BR-10             SEC-01 (pending verification)

## 15. Test Coverage Evidence

The inspected `test/widget_test.dart` contains a single widget test
named "MoneyMate app can be created" and only checks that
`const MoneyMateApp()` is not null. It does not call `pumpWidget` or
verify screen rendering, navigation, form validation, or Firebase
behavior.

No broader automated test suite or completed UAT evidence was provided
in this audit.

## 16. Known Issues and Recommended Follow-Up

  -----------------------------------------------------------------------
  ID                      Issue                   Suggested follow-up
  ----------------------- ----------------------- -----------------------
  FR-ISS-01               Transaction update      Preserve original
                          resets createdAt        createdAt; add
                                                  updatedAt

  FR-ISS-02               Category references use Use category ID or
                          name and can become     define
                          stale                   migration/deletion
                                                  policy

  FR-ISS-03               Budget duplicate        Add uniqueness
                          validation is           enforcement strategy
                          non-atomic              

  FR-ISS-04               Budget alert trigger is Decide whether
                          screen-driven           scheduled/background
                                                  evaluation is needed

  FR-ISS-05               Notification severity   Standardize `warning`,
                          types inconsistent      `danger`/`exceeded`
                                                  values

  FR-ISS-06               Firestore rules         Review and test rules
                          unverified              in Firebase Console

  FR-ISS-07               Widget test is minimal  Add actual widget,
                                                  service and calculation
                                                  tests
  -----------------------------------------------------------------------

## 17. Conclusion

This FRD captures the current MoneyMate functional baseline based on
source inspection. It can be used as a foundation for a future test plan
and BA portfolio case study, provided that implementation limitations
and unverified security/acceptance items remain clearly disclosed.
