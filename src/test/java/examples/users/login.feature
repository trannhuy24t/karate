Feature: Kiểm thử chức năng đăng nhập API reqres.in

   Background:
  * url 'https://reqres.in/api'
  * configure connectTimeout = 5000
* configure readTimeout = 5000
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