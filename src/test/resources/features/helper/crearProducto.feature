Feature: Helper crear producto

  Scenario:
    * def defaultData = read('classpath:data/dataProductos.json')
    * def data = typeof __arg !== 'undefined' ? __arg : defaultData
    * def random = java.util.UUID.randomUUID() + ''
    * def title = data.title + random

    Given url baseUrl
    And path 'products'
    And request
  """
  {
    "title": "#(title)",
    "price": #(data.price),
    "description": "#(data.description)",
    "categoryId": #(data.categoryId),
    "images": #(data.images)
  }
  """
    When method POST
    Then status 201
    And match header Content-Type contains 'application/json'

    * def result = response

