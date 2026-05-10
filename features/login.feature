Feature: User login
  As a user
  I want to login into the application
  So that I can access my account

  Background:
    Given the user is on the login page

  Scenario: Successful login with valid credentials
    Given an active account exists for email "registered.user@example.com"
    When the user enters email "registered.user@example.com"
    And the user enters password "Valid@123"
    Then the login button should be enabled
    When the user clicks the login button
    Then the user should be authenticated successfully
    And the user should be redirected to the dashboard

  Scenario: Invalid credentials should show an authentication error
    Given an active account exists for email "registered.user@example.com"
    When the user enters email "registered.user@example.com"
    And the user enters password "Wrong@123"
    And the user clicks the login button
    Then the login attempt should be rejected
    And an invalid credentials error message should be displayed
    And the user should remain on the login page

  Scenario Outline: Login button remains disabled while required fields are incomplete
    When the user enters email "<email>"
    And the user enters password "<password>"
    Then the login button should remain disabled

    Examples:
      | email                       | password  |
      |                             |           |
      | registered.user@example.com |           |
      |                             | Valid@123 |

  Scenario Outline: Required field validation prevents login when a mandatory field is missing
    When the user enters email "<email>"
    And the user enters password "<password>"
    And the user attempts to submit the login form
    Then login should not be performed
    And a required field validation message should be displayed for "<missing_field>"

    Examples:
      | email                       | password  | missing_field |
      | registered.user@example.com |           | password      |
      |                             | Valid@123 | email         |

  Scenario: Authenticated session persists after browser refresh
    Given an active account exists for email "registered.user@example.com"
    And the user logs in with email "registered.user@example.com" and password "Valid@123"
    When the user refreshes the browser
    Then the user should remain authenticated
    And the user should continue to see the dashboard