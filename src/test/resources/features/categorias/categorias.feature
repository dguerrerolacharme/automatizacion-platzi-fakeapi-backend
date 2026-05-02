Feature: Gestion de categorias

  Background:
    * url baseUrl
    * def schema = read('classpath:schemas/schemaCategorias.json')
    * def data = read('classpath:data/dataCategorias.json')

Scenario: Obtener todas las categorias
  Given path 'categories'
  When method GET
  Then status 200
  And assert response.length > 0
  And match response[0] contains schema.categoria


Scenario: Obtrener categoria por ID
  Given path 'categories', data.id
  When method GET
  Then status 200
  And match response.id == data.id
  And match response contains schema.categoria


Scenario: Crear una  nueva categoria
  * def crear = call read('classpath:features/helper/crearCategoria.feature') data
  * def response = crear.result

  And match response contains schema.categoria
  And match response.name contains data.name


Scenario: Actualizar nombre de categoria existente
  * def random = java.util.UUID.randomUUID() + ''
  * def name = data.name + random
  Given path 'categories', data.id
  And request
  """
  {
    "name": "#(name)",
    "image": "#(data.image)"
  }
  """
  When method PUT
  Then status 200
  And match response.id == 1
  And response.name = name


Scenario:  Obtener productos de una categoria especifica
  Given path 'categories', data.id, 'products'
  When method GET
  Then status 200
  And assert response.length > 0
  And match each response contains
  """
  {
    "id": '#number',
    "title": '#string',
    "price": '#number'
  }
  """


Scenario: Eliminar una categoria
  * def crear = call read('classpath:features/helper/crearCategoria.feature') data
  * def id = crear.result.id

  Given path 'categories', id
  When method DELETE
  Then assert responseStatus == 200 || responseStatus == 204

  Given path 'categories', id
  When method GET
  Then assert responseStatus == 400 || responseStatus == 404


Scenario: Crear categoria con campos invalidos
  Given path 'categories'
  And request
  """
  {
    "name": "",
    "image": []
  }
  """
  When method POST
  Then match responseStatus == 400 || responseStatus == 422