Feature: Kiem thu chuc nang dang nhap

  Background:
    * url 'http://localhost:8080/api'
    * header x-api-key = 'free_user_3FWhvMxRENIZuT0PHrOQvni8H6S'

  Scenario Outline: Dang nhap - <email> - <expectedStatus>
    Given path endpoint
    And request { email: '#(email)', password: '#(password)' }
    When method post
    * def expStatus = expectedStatus * 1
    * match responseStatus == expStatus

    Examples:
      | karate.read('classpath:examples/login/data_login.csv') |