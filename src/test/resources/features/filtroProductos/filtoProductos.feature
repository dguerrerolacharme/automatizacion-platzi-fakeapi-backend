Feature: Filtros de productos

  Background:
    * url baseUrl
    * def schema = read('classpath:schemas/schemaFiltoProductos.json')
    * def data = read('classpath:data/dataFiltoProductos.json')


  Scenario:  Filtrar producto por nombre
    Given path 'products'
    And param slug = data.title
    When method GET
    Then status 200
    And assert response.length > 0
    And match each response contains schema.filtroProductos

    * def titles = karate.map(response, function(x){ return x.title.toLowerCase() })
    * assert titles.some(x => x.includes(data.title.toLowerCase()))


  Scenario: Filtrar por precio exacto
    Given path 'products'
    And param price = data.price
    When method GET
    Then status 200
    And match response == '#[] #object'
    And match each response == '#? (_.price == data.price)'


  Scenario: Filtrar por un rango de precios
    Given path 'products'
    And param price_min = data.priceMin
    And param price_max = data.priceMax
    When method GET
    Then status 200
    And assert response.length > 0

    And assert response.every(x => x.price >= data.priceMin && x.price <= data.priceMax)


  Scenario:  Filtrar por categiryID valido
    Given path 'products'
    And param categoryId = data.categoryId
    When method GET
    Then status 200
    And assert response.length > 0
    And match each response contains schema.filtroProductos


  Scenario: Filtro combinado nombre y precio maximo
    Given path 'products'
    And param title = data.title
    And param price_max = data.priceMax
    When method GET
    Then status 200
    And assert response.length > 0

    And match each response contains schema.filtroProductos

    * def titles = karate.map(response, function(x){ return x.title.toLowerCase() })
    * assert titles.every(x => x.includes(data.title.toLowerCase()))
    * def prices = karate.map(response, function(x){ return x.price })
    * assert prices.every(p => p <= data.priceMax)


  Scenario: Filtrar por nombre inexistente
    Given path 'products'
    And param title = "nombreInv"
    When method GET
    Then status 200
    And match response == []


  Scenario: filtrar con un rango de precios invalido (precio minimo mayor al precio maximo)
    Given path 'products'
    And param price_min = data.priceMax
    And param price_max = data.priceMin
    When method GET
    Then status 200
    And match response == []


