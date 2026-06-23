Feature: Kiểm thử CRUD người dùng API reqres.in

   Background:
  * url 'https://reqres.in/api'
  * configure connectTimeout = 5000
* configure readTimeout = 5000
  * header x-api-key = 'free_user_3FWHvMxRENIZuT0PHrOQvni8H6S'
  Scenario: Lấy danh sách người dùng trang 1
    Given path 'users'
    And param page = 1
    When method get
    Then status 200
    And match response.data == '#[]'

  Scenario: Xem chi tiết người dùng theo id
    Given path 'users/2'
    When method get
    Then status 200
    And match response.data.id == 2

  Scenario: Tạo người dùng mới
    Given path 'users'
    And request { name: 'morpheus', job: 'leader' }
    When method post
    Then status 201
    And match response.name == 'morpheus'

  Scenario: Cập nhật người dùng
    Given path 'users/2'
    And request { name: 'morpheus', job: 'zion resident' }
    When method put
    Then status 200
    And match response.job == 'zion resident'

  Scenario: Xóa người dùng
    Given path 'users/2'
    When method delete
    Then status 204