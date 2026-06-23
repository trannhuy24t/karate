Feature: Kiểm thử tài nguyên màu sắc (Resource)

  Background:
    * url 'https://reqres.in/api'
    * header x-api-key = 'free_user_3FWHvMxRENIZuT0PHrOQvni8H6S'

  Scenario: Lấy danh sách resource
    Given path 'unknown'
    When method get
    Then status 200
    And match response.data == '#[]'

  Scenario: Lấy chi tiết resource theo id
    Given path 'unknown/2'
    When method get
    Then status 200
    And match response.data.id == 2
    And match response.data.name == '#string'

  Scenario: Resource không tồn tại
    Given path 'unknown/23'
    When method get
    Then status 404