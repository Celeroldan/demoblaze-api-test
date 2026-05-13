Feature: Pruebas de Signup en DemoBlaze

  Background:
    * url 'https://api.demoblaze.com'

  Scenario: Crear un nuevo usuario

    * def newUser = 'user' + java.lang.System.currentTimeMillis()

    Given path 'signup'
    And request
    """
    {
      "username": "#(newUser)",
      "password": "calidad1"
    }
    """
    When method post
    Then status 200

    * print response

    * assert response.trim() == '""'

  Scenario: Intentar crear usuario existente

    Given path 'signup'
    And request
    """
    {
      "username": "croldan",
      "password": "calidad1"
    }
    """
    When method post
    Then status 200

    * print response

    * match response.errorMessage == 'This user already exist.'