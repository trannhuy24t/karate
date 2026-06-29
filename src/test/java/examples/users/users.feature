Feature: Kiem thu CRUD nguoi dung

  Background:
    * url 'http://localhost:8080/api'
    * header x-api-key = 'free_user_3FWhvMxRENIZuT0PHrOQvni8H6S'

  Scenario Outline: GET - <endpoint> - <expectedStatus>
    Given path endpoint
    When method get
    * def expStatus = ~~(expectedStatus + '').trim()
    * match responseStatus == expStatus

    Examples:
      | karate.filter(karate.read('classpath:examples/users/data_users.csv'), function(r){ return r.method == 'get' }) |

  Scenario Outline: POST - <endpoint> - <expectedStatus>
    Given path endpoint
    And request karate.fromString(requestBody)
    When method post
    * def expStatus = ~~(expectedStatus + '').trim()
    * match responseStatus == expStatus

    Examples:
      | karate.filter(karate.read('classpath:examples/users/data_users.csv'), function(r){ return r.method == 'post' }) |

  Scenario Outline: PUT - <endpoint> - <expectedStatus>
    Given path endpoint
    And request karate.fromString(requestBody)
    When method put
    * def expStatus = ~~(expectedStatus + '').trim()
    * match responseStatus == expStatus

    Examples:
      | karate.filter(karate.read('classpath:examples/users/data_users.csv'), function(r){ return r.method == 'put' }) |

  Scenario Outline: DELETE - <endpoint> - <expectedStatus>
    Given path endpoint
    When method delete
    * def expStatus = ~~(expectedStatus + '').trim()
    * match responseStatus == expStatus

    Examples:
      | karate.filter(karate.read('classpath:examples/users/data_users.csv'), function(r){ return r.method == 'delete' }) |