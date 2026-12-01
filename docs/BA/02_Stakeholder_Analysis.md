# MoneyMate -- Stakeholder Analysis

**Version:** 2.0\
**Status:** Draft -- BA Portfolio Project\
**Approach:** Retrospective stakeholder mapping\
**Baseline date:** 01/12/2026

> This is a simulated stakeholder analysis for an individual portfolio
> project. No external stakeholder interviews, surveys, workshops, or
> formal approvals are claimed. Roles other than the project author are
> perspectives used for analysis, not confirmed separate team members.

## 1. Purpose

Identify stakeholder perspectives relevant to MoneyMate, understand
their likely interests, and document a reasonable communication and
validation approach for future development.

## 2. Stakeholder Register

  ----------------------------------------------------------------------------------
  ID          Stakeholder / Reality in     Main interest     Influence   Interest
              perspective   this portfolio                               
  ----------- ------------- -------------- ----------------- ----------- -----------
  SH-01       Project       Actual project Project scope,    High        High
              Author /      author         learning                      
              Product Owner                outcomes,                     
              perspective                  portfolio quality             

  SH-02       Business      Performed by   Clear             High        High
              Analyst       project author requirements,                 
              perspective                  rules,                        
                                           traceability and              
                                           documentation                 

  SH-03       Developer     Performed by   Feasible          High        High
              perspective   project author implementation,               
                                           maintainable                  
                                           code, integration             

  SH-04       Tester        Intended       Testability,      Medium      High
              perspective   portfolio      defect                        
                            role; testing  identification,               
                            artifacts not  expected behavior             
                            yet evidenced                                
                            by this source                               
                            audit                                        

  SH-05       Target End    Hypothetical   Simple entry,     Medium      High
              User          user; no       accurate totals,              
                            validated      privacy,                      
                            participant    understandable                
                                           budget status                 

  SH-06       Firebase /    External       Correct           Medium      Medium
              platform      technical      configuration,                
              services      dependency     service                       
                                           availability,                 
                                           access control                
  ----------------------------------------------------------------------------------

## 3. Stakeholder Needs and Expectations

### SH-01 -- Project Author / Product Owner Perspective

-   Maintain a clear and achievable portfolio scope.
-   Demonstrate end-to-end product thinking.
-   Keep project documentation aligned with the app.
-   Identify risks and prioritize future improvements.

### SH-02 -- Business Analyst Perspective

-   Describe current behavior accurately.
-   Separate implemented behavior from assumptions and proposed
    requirements.
-   Define business rules and acceptance criteria.
-   Maintain requirement traceability.

### SH-03 -- Developer Perspective

-   Receive unambiguous functional requirements.
-   Understand data fields, validation and navigation.
-   Avoid undocumented behavior and inconsistent calculations.
-   Keep Firebase dependencies and data access understandable.

### SH-04 -- Tester Perspective

-   Have testable preconditions, steps and expected results.
-   Cover positive, negative, boundary, empty and error cases.
-   Verify calculations, user data separation and CRUD operations.
-   Record defects and retest fixes.

### SH-05 -- Target End User (Hypothesis)

-   Enter transactions with minimal effort.
-   Understand income, expenses, wallet balances and budgets.
-   Find previous transactions.
-   Receive useful budget warnings without confusing or duplicate
    alerts.
-   Trust that financial data is private.

### SH-06 -- Firebase / Platform Dependency

-   Correct client configuration.
-   Valid authentication and database requests.
-   Appropriate deployed security rules.
-   Connectivity and service availability.

## 4. Power--Interest Assessment

  -----------------------------------------------------------------------
  Group                   Stakeholders            Engagement approach
  ----------------------- ----------------------- -----------------------
  Manage closely          Project Author / PO,    Review scope, code,
                          BA, Developer           requirements and risks
                          perspectives            continuously

  Keep satisfied          Platform / Firebase     Maintain configuration,
                          dependency              monitor integration
                                                  errors and verify
                                                  access rules

  Keep informed           Tester perspective,     Provide clear
                          target end user         requirements, test
                                                  evidence and feedback
                                                  channels

  Monitor                 No confirmed            Reassess if real users
                          low-interest external   or collaborators join
                          stakeholder             
  -----------------------------------------------------------------------

This matrix is an initial portfolio assessment and should be updated
when real stakeholders are identified.

## 5. Communication and Validation Plan (Proposed)

  ------------------------------------------------------------------------------------
  Activity       Participants   Purpose        Timing                  Evidence to
                                                                       retain
  -------------- -------------- -------------- ----------------------- ---------------
  Scope review   Author / PO    Confirm        At milestone            Scope decision
                 perspective    feature                                log
                                boundaries                             

  Requirement    BA + Developer Check clarity  Before                  Requirement
  review         perspectives   and            implementation/change   review notes
                                feasibility                            

  Test case      Tester +       Ensure         Before test execution   Test cases and
  review         Developer      requirements                           review comments
                 perspectives   are testable                           

  Usability      Target users,  Validate ease  After a usable build    Consent-based
  feedback       if recruited   of entry and                           feedback
                                navigation                             summary

  Security       Developer /    Verify         Before real personal    Rules review
  review         Firebase owner deployed       data use                evidence
                                Firestore                              
                                rules                                  

  Release        PO + Tester    Review defects Before portfolio        Release
  readiness      perspectives   and acceptance release                 checklist
                                status                                 
  ------------------------------------------------------------------------------------

No activity in this table should be marked completed unless evidence is
actually collected.

## 6. Stakeholder Risks

  -----------------------------------------------------------------------
  ID                      Risk                    Mitigation
  ----------------------- ----------------------- -----------------------
  SR-01                   Target user needs are   Conduct short user
                          assumed rather than     interviews or usability
                          validated               sessions in a future
                                                  iteration

  SR-02                   Solo project may lack   Ask a peer/mentor to
                          independent review      review requirements and
                                                  test cases

  SR-03                   BA, developer and       Use explicit acceptance
                          tester perspectives may criteria and
                          share the same bias     evidence-based test
                                                  results

  SR-04                   Financial data is       Verify Firebase Console
                          sensitive and security  rules and test
                          rules are unverified    cross-user access
                                                  denial before using
                                                  real data

  SR-05                   Documentation may       Use the labels
                          overstate implemented   Implemented, Inferred,
                          behavior                Proposed and Unverified
                                                  throughout
  -----------------------------------------------------------------------

## 7. Conclusion

MoneyMate is currently an individual portfolio project. The project
author performs multiple simulated roles. The target end user remains a
hypothesis until actual feedback is gathered. This analysis provides a
practical stakeholder plan without claiming external validation.
