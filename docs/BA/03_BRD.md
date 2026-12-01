# MoneyMate -- Business Requirements Document (BRD)

**Version:** 2.0\
**Status:** Draft -- Retrospective / Reverse-engineered Portfolio
Project\
**Baseline date:** 01/12/2026

> This BRD is reconstructed from source-code inspection of the current
> application. Business problems and user needs are hypotheses;
> requirements below describe implemented product capabilities unless
> marked otherwise. No stakeholder sign-off or UAT is claimed.

## 1. Purpose

Describe the business scope, objectives, requirements, rules,
assumptions, constraints, risks and traceability for MoneyMate, a mobile
personal finance tracking application.

## 2. Business Context

MoneyMate supports manual recording and review of personal income and
expenses. The product hypothesis is that users benefit from
consolidating records, categorizing spending, managing wallet balances,
setting monthly budgets and reviewing monthly summaries.

## 3. Problem Statements (Hypotheses)

  -----------------------------------------------------------------------
  ID                                  Problem hypothesis
  ----------------------------------- -----------------------------------
  PB-01                               Users may need a more organized way
                                      to record personal financial
                                      transactions.

  PB-02                               Users may want a quick overview of
                                      recorded income and expenses.

  PB-03                               Users may need to classify
                                      transactions by category and
                                      wallet.

  PB-04                               Users may want to compare category
                                      spending with a monthly limit.

  PB-05                               Users may need to search and review
                                      transaction history.
  -----------------------------------------------------------------------

These problem statements have not been validated through user research.

## 4. Business Objectives

  -----------------------------------------------------------------------
  ID                      Objective               Current evidence
  ----------------------- ----------------------- -----------------------
  BO-01                   Provide a central place Transaction module
                          to record income and    
                          expenses                

  BO-02                   Organize transactions   Wallet/category modules
                          by wallet and category  

  BO-03                   Summarize recorded      Dashboard and
                          financial activity      Statistics

  BO-04                   Track spending against  Budget module
                          monthly category limits 

  BO-05                   Provide basic account   Firebase Auth and
                          and profile management  Profile
  -----------------------------------------------------------------------

No quantitative KPI or business outcome has been measured.

## 5. Scope

### 5.1 In Scope

-   Account registration, login, logout and password-reset email.
-   Dashboard summary and recent transactions.
-   Transaction CRUD, search, filters and totals.
-   Wallet CRUD and wallet balance calculation.
-   Category CRUD, separated by income/expense type.
-   Monthly category budget CRUD, calculation and threshold alerts.
-   Monthly financial statistics.
-   In-app notification management.
-   Basic profile actions.

### 5.2 Out of Scope

-   Bank integration and automatic transaction import.
-   Transfers or payment execution.
-   Investment management or advice.
-   Shared budgets and multi-user household accounts.
-   Business accounting.
-   AI financial assistant or forecasting.
-   OS push notifications.
-   Exporting reports.

## 6. Business Requirements

Priority labels are portfolio prioritization, not stakeholder-approved
priorities.

  -----------------------------------------------------------------------
  ID                Business          Priority          Status
                    requirement                         
  ----------------- ----------------- ----------------- -----------------
  BR-01             The system shall  Must              Implemented
                    allow an                            
                    individual to                       
                    access the app                      
                    using an                            
                    authenticated                       
                    account                             

  BR-02             The system shall  Must              Implemented
                    support recording                   
                    and managing                        
                    income and                          
                    expense                             
                    transactions                        

  BR-03             The system shall  Must              Implemented
                    support                             
                    organizing                          
                    transactions by                     
                    wallet                              

  BR-04             The system shall  Must              Implemented
                    support                             
                    maintaining                         
                    income and                          
                    expense                             
                    categories                          

  BR-05             The system shall  Must              Implemented
                    support monthly                     
                    spending limits                     
                    by expense                          
                    category                            

  BR-06             The system shall  Must              Implemented
                    provide a                           
                    dashboard summary                   
                    of recorded                         
                    financial                           
                    activity                            

  BR-07             The system shall  Should            Implemented
                    provide monthly                     
                    income/expense                      
                    statistics                          

  BR-08             The system shall  Should            Implemented
                    provide in-app                      
                    notifications and                   
                    read-state                          
                    management                          

  BR-09             The system shall  Should            Implemented
                    provide basic                       
                    profile                             
                    information and                     
                    account actions                     

  BR-10             User financial    Must              Expected
                    data shall be                       requirement;
                    protected from                      deployed rules
                    access by other                     unverified
                    users                               
  -----------------------------------------------------------------------

## 7. Business Rules

  -----------------------------------------------------------------------
  ID                                  Rule
  ----------------------------------- -----------------------------------
  B-RULE-01                           Each transaction is classified as
                                      income or expense.

  B-RULE-02                           Transaction title must not be empty
                                      and amount must be greater than
                                      zero.

  B-RULE-03                           A transaction is linked to a wallet
                                      and a category in the current form.

  B-RULE-04                           Wallet initial balance must be zero
                                      or greater.

  B-RULE-05                           Wallet names must be unique
                                      case-insensitively within a user's
                                      wallet list.

  B-RULE-06                           Category type is income or expense;
                                      duplicate names are checked
                                      case-insensitively within the same
                                      type.

  B-RULE-07                           A budget applies to an expense
                                      category and a calendar month
                                      (`YYYY-MM`).

  B-RULE-08                           Budget limit must be greater than
                                      zero.

  B-RULE-09                           Budget spending is the sum of
                                      expense transactions matching
                                      category name and month.

  B-RULE-10                           Budget warning is generated at 80%
                                      or more; a danger-level
                                      notification is generated at 100%
                                      or more.

  B-RULE-11                           Dashboard net balance equals
                                      recorded income minus recorded
                                      expense and excludes wallet initial
                                      balances.

  B-RULE-12                           Wallet balance equals initial
                                      balance plus linked income minus
                                      linked expense.

  B-RULE-13                           Monthly statistics include
                                      transactions whose transaction date
                                      is in the selected month.

  B-RULE-14                           User data is stored under the
                                      authenticated user's UID in client
                                      service paths; actual access
                                      enforcement depends on Firestore
                                      rules.
  -----------------------------------------------------------------------

## 8. Business Acceptance Criteria

  -----------------------------------------------------------------------
  ID                                  Acceptance criteria
  ----------------------------------- -----------------------------------
  BAC-01                              An unauthenticated user is routed
                                      to Login; an authenticated user is
                                      routed to Dashboard.

  BAC-02                              A valid transaction can be created,
                                      viewed, edited and deleted.

  BAC-03                              Invalid transaction title, amount
                                      or type is rejected by the
                                      service/form validation.

  BAC-04                              Transaction search and selected
                                      filters return matching records.

  BAC-05                              Wallet balance reflects initial
                                      balance and transactions linked to
                                      that wallet.

  BAC-06                              Wallet deletion is blocked in the
                                      UI when linked transactions exist.

  BAC-07                              Categories can be maintained
                                      separately for income and expense.

  BAC-08                              Budget spending and remaining
                                      amount reflect category/month
                                      expense records.

  BAC-09                              Budget warning/danger notification
                                      is created when the applicable
                                      threshold is reached and the budget
                                      screen checks the data.

  BAC-10                              Statistics show income, expense,
                                      net amount and expense category
                                      share for the selected month.

  BAC-11                              Notifications can be read
                                      individually, read in bulk and
                                      deleted.

  BAC-12                              Profile display name can be updated
                                      and password reset email can be
                                      requested.

  BAC-13                              Cross-user access to financial
                                      records is denied by deployed
                                      Firestore rules. **Pending
                                      verification; not evidenced by
                                      local source audit.**
  -----------------------------------------------------------------------

These criteria describe expected observable behavior; no formal
acceptance run has been recorded.

## 9. Assumptions

-   Users manually enter transaction data.
-   User-entered records are sufficiently accurate for calculations.
-   Users have internet access for Firebase-backed operations.
-   Each user is intended to have an isolated financial data space.
-   The current app is a personal-finance portfolio product rather than
    a production banking system.

## 10. Constraints

-   Flutter client and Firebase Authentication / Cloud Firestore.
-   Scope limited to the source version inspected on 01/12/2026.
-   No bank APIs or payment gateway.
-   No confirmed deployed Firestore rules file in the repository.
-   No measured performance, accessibility, or usability benchmarks.

## 11. Dependencies

  -----------------------------------------------------------------------
  ID                      Dependency              Impact
  ----------------------- ----------------------- -----------------------
  DEP-01                  Firebase Authentication Account lifecycle and
                                                  authenticated state

  DEP-02                  Cloud Firestore         Persist and stream user
                                                  data

  DEP-03                  Internet / Firebase     Data operations may
                          availability            fail or be delayed

  DEP-04                  Transaction records     Dashboard, wallet
                                                  calculations, budgets
                                                  and statistics

  DEP-05                  Category records        Transaction
                                                  classification and
                                                  budget setup
  -----------------------------------------------------------------------

## 12. Risks and Open Issues

  --------------------------------------------------------------------------
  ID                Issue / risk         Business impact   Suggested action
  ----------------- -------------------- ----------------- -----------------
  OI-01             Deployed Firestore   Potential         Inspect Firebase
                    rules not verified   exposure or       Console rules and
                                         blocked access    test with two
                                                           accounts

  OI-02             Category             Inconsistent      Define restrict,
                    rename/delete can    totals or         migrate or
                    leave old            orphaned          soft-delete
                    transaction/budget   references        policy
                    category strings                       

  OI-03             Transaction update   Creation          Preserve original
                    resets `createdAt`   timestamp may     `createdAt` and
                                         become misleading update separate
                                                           `updatedAt`

  OI-04             Budget match uses    Rename may change Consider stable
                    category name        budget            category ID
                                         calculation       

  OI-05             Budget duplicate     Concurrent        Add stronger
                    check is client-side duplicate budgets uniqueness
                                         may be created    strategy /
                                                           transaction

  OI-06             Budget alerts are    Alerts may not be Clarify expected
                    screen-driven, not   generated until   notification
                    background           screen is opened  timing

  OI-07             `danger` and         Alert severity    Standardize
                    `exceeded`           may display       notification type
                    notification types   inconsistently    constants
                    differ                                 

  OI-08             Current widget test  Low automated     Add widget and
                    does not exercise UI regression        service tests
                                         coverage          

  OI-09             No real user         User needs remain Gather feedback
                    research or          assumptions       and record
                    acceptance evidence                    findings
  --------------------------------------------------------------------------

## 13. Requirement Traceability

  -----------------------------------------------------------------------
  Business requirement                Related functional requirements
  ----------------------------------- -----------------------------------
  BR-01 Account                       FR-AUTH-01 to FR-AUTH-04

  BR-02 Transactions                  FR-TRANS-01 to FR-TRANS-09

  BR-03 Wallets                       FR-WALLET-01 to FR-WALLET-05

  BR-04 Categories                    FR-CAT-01 to FR-CAT-04

  BR-05 Budgets                       FR-BUD-01 to FR-BUD-06

  BR-06 Dashboard                     FR-DASH-01

  BR-07 Statistics                    FR-STAT-01 to FR-STAT-04

  BR-08 Notifications                 FR-NOTI-01 to FR-NOTI-05

  BR-09 Profile                       FR-PRO-01 to FR-PRO-05

  BR-10 Data protection               SEC-01 (expected, pending rules
                                      verification)
  -----------------------------------------------------------------------

## 14. Conclusion

This BRD establishes a business-level description of the MoneyMate
implementation. Requirements are derived from code and should be
reviewed against real user needs before being treated as approved
requirements.
