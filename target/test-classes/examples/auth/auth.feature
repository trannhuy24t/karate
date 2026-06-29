Feature: Dang ky tai khoan

  Background:
    * url 'http://localhost:8080/api'
    * header x-api-key = 'free_user_3FWhvMxRENIZuT0PHrOQvni8H6S'

  Scenario Outline: Dang ky - <email> - <expectedStatus>
    Given path endpoint
    And request { email: '#(email)', password: '#(password)' }
    When method post
    * def expStatus = expectedStatus * 1
    * match responseStatus == expStatus

    Examples:
      | karate.read('classpath:examples/auth/data_register.csv') |