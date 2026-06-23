Feature: Kiểm thử biên và dữ liệu đầu vào (Data-driven & Validation)

  Background:
    * url 'https://reqres.in/api'
    * header x-api-key = 'free_user_3FWHvMxRENIZuT0PHrOQvni8H6S'

  Scenario Outline: Kiểm tra lấy người dùng với nhiều id khác nhau
    Given path 'users/<id>'
    When method get
    Then status <expectedStatus>

    Examples:
      | id | expectedStatus |
      | 1  | 200            |
      | 2  | 200            |
      | 99 | 404            |
      | -1 | 404            |

  Scenario: Kiểm tra schema response danh sách users
    Given path 'users'
    And param page = 2
    When method get
    Then status 200
    And match response ==
    """
    {
      page: '#number',
      per_page: '#number',
      total: '#number',
      total_pages: '#number',
      data: '#[] #object',
      support: '#object',
      _meta: '#object'
    }
    """