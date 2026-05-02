Feature: Helper crear categoria

  Scenario:
    * def defaultData = read('classpath:data/dataCategorias.json')
    * def data = typeof __arg !== 'undefined' ? __arg : defaultData
    * def random = java.util.UUID.randomUUID() + ''
    * def name = data.name + random

    Given url baseUrl
    And path 'categories'
    And request
    """
    {
      "name": "#(name)",
      "image": "#(data.image)"
    }
    """
    When method POST
    Then status 201
    And match header Content-Type contains 'application/json'
    * def result = response
