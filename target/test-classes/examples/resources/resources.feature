Feature: Kiem thu tai nguyen mau sac (Resource)

  Background:
    * url 'http://localhost:8080/api'
    * header x-api-key = 'free_user_3FWhvMxRENIZuT0PHrOQvni8H6S'

  Scenario Outline: Lay resource - <endpoint> - <expectedStatus>
    Given path endpoint
    When method get
    * def expStatus = expectedStatus * 1
    * match responseStatus == expStatus
    * if (expStatus == 200 && expectedId != '') karate.match(response.data.id, expectedId * 1)
    * if (expStatus == 200 && expectedId == '') karate.match(response.data, '#[]')

    Examples:
      | karate.read('classpath:examples/resources/data_resources.csv') |