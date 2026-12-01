# MoneyMate -- Project Overview

**Project:** MoneyMate -- Personal Finance Management Mobile
Application\
**Document:** Project Overview\
**Version:** 2.0\
**Status:** Draft -- BA Portfolio Project\
**Documentation approach:** Retrospective / reverse-engineered analysis\
**Baseline date:** 01/12/2026\
**Prepared by:** Individual portfolio project author

> **Documentation note:** This overview is reconstructed from the
> implemented application and source-code inspection. It is not evidence
> of formal stakeholder interviews, approved business requirements, or
> user validation. Statements about user problems and target users are
> hypotheses unless explicitly marked as implemented behavior.

## 1. Project Introduction

MoneyMate is a Flutter mobile application intended to help an individual
record and review personal income and expenses. The current
implementation includes account authentication, transaction management,
wallets, categories, budgets, monthly statistics, in-app notifications,
and profile settings.

The application uses Firebase Authentication for account authentication
and Cloud Firestore for user-scoped data storage. The user enters
financial transactions manually; the application does not connect
directly to bank accounts.

## 2. Business Context and Problem Hypothesis

The project is based on the hypothesis that individuals may find it
useful to keep income and expense records in one place and review them
by category, wallet, or month.

Potential problems the product aims to address (not validated through
user research): - Financial records may be spread across notes,
spreadsheets, or separate tools. - Users may want a quick view of
recorded income and expenses. - Users may need to organize transactions
by category and wallet. - Users may want to compare spending with a
monthly category budget. - Users may want to find or review previous
transactions.

## 3. Product Objectives

  -----------------------------------------------------------------------
  ID                      Objective               Evidence / status
  ----------------------- ----------------------- -----------------------
  PO-01                   Provide a single mobile Implemented transaction
                          place to record income  module
                          and expenses            

  PO-02                   Allow users to organize Implemented category
                          transactions by         and wallet modules
                          category and wallet     

  PO-03                   Show recorded financial Implemented dashboard
                          totals and recent       
                          transactions            

  PO-04                   Let users set monthly   Implemented budget
                          category spending       module
                          limits                  

  PO-05                   Provide monthly         Implemented statistics
                          summaries and category  module
                          spending breakdown      

  PO-06                   Provide account access  Implemented Firebase
                          and basic profile       Auth flows
                          actions                 
  -----------------------------------------------------------------------

These are portfolio product objectives, not business targets approved by
an external organization. No quantitative success metrics have been
measured.

## 4. Target Users

The intended user group is individuals who want to manually track
personal finances. Potential examples include students and working
adults.

The personas below are **hypotheses**, not validated personas: - A
student tracking living and education expenses. - An employee tracking
salary and monthly spending. - An individual managing cash, bank, or
e-wallet balances.

## 5. Scope

### 5.1 In Scope -- Current Implementation

  -----------------------------------------------------------------------
  Module                              Current capabilities
  ----------------------------------- -----------------------------------
  Authentication                      Register, login, logout,
                                      password-reset email, auth-state
                                      routing

  Dashboard                           Income, expense and net balance
                                      summary; latest three transactions;
                                      quick actions

  Transactions                        Create, list, edit, delete, search
                                      and filter transactions;
                                      transaction totals

  Wallets                             Create, view, edit, delete
                                      (deletion blocked in UI when linked
                                      transactions exist); wallet balance
                                      calculation

  Categories                          View by income/expense type;
                                      create, edit and delete categories

  Budgets                             Monthly category budget
                                      create/edit/delete;
                                      spent/remaining/progress; threshold
                                      notifications

  Statistics                          Select month; income, expense, net
                                      total; expense by category;
                                      income/expense bars

  Notifications                       View, mark read, mark all read,
                                      delete, unread count

  Profile                             View account name/email, edit
                                      display name, request password
                                      reset, logout, About
  -----------------------------------------------------------------------

### 5.2 Out of Scope -- Current Version

-   Automatic bank transaction synchronization.
-   Bank transfers, payment processing, or bill payment.
-   Investment portfolio management or financial advice.
-   Shared household or multi-user budgets.
-   Business accounting.
-   AI chatbot or financial forecasting.
-   Operating-system push notifications.
-   Data export/report download (not implemented in inspected screens).

## 6. Product and Technical Context

  -----------------------------------------------------------------------
  Item                                Current baseline
  ----------------------------------- -----------------------------------
  Client                              Flutter mobile application

  Authentication                      Firebase Authentication

  Database                            Cloud Firestore

  Firebase project ID                 `moneymate-d18f2`

  Confirmed FlutterFire               Android and Web
  configurations                      

  Android application ID              `com.example.moneymate`

  Data organization                   User-scoped collections under
                                      `users/{uid}/...` in service code

  UI theme                            Pink and white

  Currency display                    VND (`đ`)

  Date display in transaction         dd/mm/yyyy
  list/forms                          
  -----------------------------------------------------------------------

The presence of user-scoped document paths in client code does not prove
that deployed Firestore Security Rules enforce access control. Rules
were not found in the local repository and have not been verified in
Firebase Console.

## 7. Important Calculation Definitions

-   **Dashboard net balance:** total recorded income minus total
    recorded expense across transactions. Wallet initial balances are
    not included.
-   **Wallet balance:** wallet initial balance plus income transactions
    linked to that wallet minus linked expense transactions.
-   **Monthly statistics:** transactions whose transaction date falls in
    the selected calendar month.
-   **Budget spending:** expense transactions matching the budget
    category name and month.

The dashboard balance and total wallet balance may therefore differ by
design.

## 8. Known Limitations and Risks

  -----------------------------------------------------------------------
  ID                      Limitation / risk       Status
  ----------------------- ----------------------- -----------------------
  L-01                    Firestore deployed      Open verification
                          security rules not      
                          verified                

  L-02                    Transaction update      Observed in source
                          writes a new server     
                          timestamp to            
                          `createdAt` through     
                          model serialization     

  L-03                    Category                Observed in source
                          deletion/rename does    
                          not protect or migrate  
                          existing                
                          transaction/budget      
                          references              

  L-04                    Budget matching uses    Observed in source
                          category name rather    
                          than stable category ID 

  L-05                    Budget duplicate        Observed in service
                          validation is           
                          client-side and not     
                          atomic                  

  L-06                    Budget alert generation Observed in source
                          is screen/data-change   
                          driven, not background  
                          monitoring              

  L-07                    Notification type       Observed in source
                          `danger` is not         
                          recognized as the red   
                          `exceeded` type by      
                          notification UI         

  L-08                    Widget test only checks Observed in test file
                          that `MoneyMateApp()`   
                          is non-null; it does    
                          not pump or test UI     
                          behavior                

  L-09                    No automated            Not performed / not
                          acceptance/UAT evidence evidenced
                          was provided            
  -----------------------------------------------------------------------

## 9. Assumptions and Constraints

### Assumptions

-   Users manually enter transaction data.
-   User-provided data is the basis for summaries and budgets.
-   Users have internet access when Firebase operations require it.
-   Each account is intended to manage its own financial records.

### Constraints

-   Scope is limited to the inspected application version.
-   The client is built with Flutter and Firebase services.
-   Financial summaries depend on the completeness and accuracy of
    user-entered data.
-   Security, performance, and usability have not been formally audited
    or measured.

## 10. Documentation Set

  -----------------------------------------------------------------------
  Document                            Purpose
  ----------------------------------- -----------------------------------
  01 Project Overview                 Product context, scope, objectives
                                      and baseline

  02 Stakeholder Analysis             Actual and simulated portfolio
                                      stakeholder perspectives

  03 BRD                              Business-level requirements, rules
                                      and acceptance criteria

  04 FRD                              Detailed functional behavior and
                                      validation
  -----------------------------------------------------------------------

## 11. Conclusion

MoneyMate is a personal finance tracking portfolio application with
implemented transaction, wallet, category, budget, statistics,
notification, authentication, and profile features. This document set
describes the inspected implementation as a retrospective BA exercise.
Any future enhancement or unverified behavior is separated from the
current baseline.
