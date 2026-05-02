Feature: Helper crear un usuario

  Scenario:
    * def defaultData = read('classpath:data/dataUsuarios.json')
    * def data = typeof __arg !== 'undefined' ? __arg : defaultData
    * def random = java.lang.System.currentTimeMillis()
    * def email = data.email + random + data.dominioEmail
    * def name = data.name + random

    Given url baseUrl
    And path 'users'
    And request
  """
  {
    "name": "#(name)",
    "email": "#(email)",
    "password": "#(data.password)",
    "avatar": "#(data.avatar)"
  }
  """
    When method POST
    Then status 201
    And match header Content-Type contains 'application/json'
    * def result = response

