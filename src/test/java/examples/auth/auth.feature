Feature: Kiểm thử chức năng xác thực (Authentication)

  Background:
    * url 'https://reqres.in/api'
    * header x-api-key = 'free_user_3FWHvMxRENIZuT0PHrOQvni8H6S'

  Scenario: Đăng nhập thành công
    Given path 'login'
    And request { email: 'eve.holt@reqres.in', password: 'cityslicka' }
    When method post
    Then status 200
    And match response.token == '#string'

  Scenario: Đăng nhập thất bại - thiếu password
    Given path 'login'
    And request { email: 'eve.holt@reqres.in' }
    When method post
    Then status 400
    And match response.error == 'Missing password'

  Scenario: Đăng ký thành công
    Given path 'register'
    And request { email: 'eve.holt@reqres.in', password: 'pistol' }
    When method post
    Then status 200
    And match response.id == '#number'
    And match response.token == '#string'

  Scenario: Đăng ký thất bại - thiếu password
    Given path 'register'
    And request { email: 'sydney@fife' }
    When method post
    Then status 400
    And match response.error == 'Missing password'