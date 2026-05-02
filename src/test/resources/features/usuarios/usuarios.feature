Feature: Gestion de ususarios

  Background:
    * url baseUrl
    * def schema = read('classpath:schemas/schemaUsuarios.json')
    * def data = read('classpath:data/dataUsuarios.json')

  Scenario:  Obtener la lista de todos los usuarios
    Given path 'users'
    When method GET
    Then status 200
    And assert response.length > 0
    And match response[0] contains schema.usuario


  Scenario:  Obtener un usuario por ID
    Given path 'users', 1
    When method GET
    Then status 200
    And match response.id == 1
    And match response contains schema.usuario


  Scenario: Crear un nuevo usuario
    * def crear = call read('classpath:features/helper/crearUsuarios.feature') data
    * def response = crear.result

    And match response contains schema.usuario
    And match response.name contains data.name


  Scenario: Flujo completo de gestion de usuario (cerear, buscar, actualizar)
    * def crear = call read('classpath:features/helper/crearUsuarios.feature') data
    * def id = crear.result.id

    Given path 'users', id
    When method GET
    Then status 200
    And match response contains schema.usuario

    * def email = crear.result.email
    * def random = java.lang.System.currentTimeMillis()
    * def nombreNuevo = crear.result.name + random

    Given path 'users', id
    And request
    """
    {
      "name": "#(nombreNuevo)",
      "email": "#(email)",
      "password": "#(data.password)",
      "avatar": "#(data.avatar)"
    }
    """
    When method PUT
    Then status 200
    And match response.name == nombreNuevo

  Scenario: Verificar un email registrado
    * def crear = call read('classpath:features/helper/crearUsuarios.feature') data
    * def email = crear.result.email

    Given path 'users'
    When method GET
    Then status 200
    And assert response.length > 0
    * def emails = karate.map(response, x => x.email)
    Then assert emails.includes(email)

  Scenario: Crear un usuario con email duplicado
    * def random = java.lang.System.currentTimeMillis()
    * def name = data.name + random

    Given path 'users'
    And request
  """
  {
    "name": "#(name)",
    "email": "#(data.email)",
    "password": "#(data.password)",
    "avatar": "#(data.avatar)"
  }
  """
    When method POST
    Then status 400
    And match header Content-Type contains 'application/json'
    * def result = response


  Scenario: Obtener usuario con ID que no existe
    Given path 'users', 999999
    When method GET
    Then status 400