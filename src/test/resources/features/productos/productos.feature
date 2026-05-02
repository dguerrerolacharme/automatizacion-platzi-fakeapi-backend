Feature: Gestion de productos

  Background:
    * url baseUrl
    * def schema = read('classpath:schemas/productosSchema.json')
    * def data = read('classpath:data/dataProductos.json')

  Scenario: Obtener la lista de productos
    Given path 'products'
    When method GET
    Then status 200
    And match response == '#[]'
    And match responseHeaders['Content-Type'][0] contains 'application/json'


  Scenario: Crear un producto

    * def data = read('classpath:data/dataProductos.json')

    * def crear = call read('classpath:features/helper/crearProducto.feature') data
    * def response = crear.result

    And match response contains schema.producto
    And match response.title contains data.title


  Scenario: Obtener un producto por ID

    Given path 'products', 1
    When method GET
    Then status 200
    And match response.id == 1
    And match response contains schema.producto

  Scenario:  Actualizar un producto creado

    * def crear = call read('classpath:features/helper/crearProducto.feature') data
    * def response = crear.result

    And match response contains schema.producto
    And match response.title contains data.title
    * def id = response.id
    * def title = response.title
    * def imageUrl = response.images

    * def newTitle = title + ' updated'
    * def newImage = imageUrl + '-updated'

    Given path 'products', id
    And request
    """
    {
      "title": "#(newTitle)",
      "price": 150,
      "description": "Producto actualizado",
      "categoryId": #(data.categoryId),
      "images": ["#(newImage)"]
    }
    """
    When method PUT
    Then status 200

    And match response.title == newTitle
    And match response.price == 150
    And match response.updatedAt == '#notnull'
    And match response contains schema.producto

  Scenario: Eliminar un producto creado

    * def crear = call read('classpath:features/helper/crearProducto.feature') data
    * def id = crear.result.id

    Given path 'products', id
    When method DELETE
    Then assert responseStatus == 200 || responseStatus == 204

    Given path 'products', id
    When method GET
    Then match response.name == 'EntityNotFoundError'

  Scenario: Obtener un producto con ID inexistente
    Given path 'praducts', 123456
    When  method GET
    Then assert responseStatus == 400 || responseStatus == 404


  Scenario: Crear producto sin datos
    Given path 'products'
    And request
    """
    {
      "title": "",
      "price": -10,
      "description": "",
      "categoryId": null,
      "images": []
    }
    """
    When method POST
    Then match responseStatus == 400 || responseStatus == 422

