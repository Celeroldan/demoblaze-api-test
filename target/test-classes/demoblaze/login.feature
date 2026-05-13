Feature: Pruebas de Login en DemoBlaze

  Background:
    * url 'https://api.demoblaze.com'

  Scenario: Usuario y contraseña correctos

    * def dynamicUser = 'user' + java.lang.System.currentTimeMillis()
    * def dynamicPass = 'calidad1'

    # signup
    Given path 'signup'
    And request
    """
    {
      "username": "#(dynamicUser)",
      "password": "#(dynamicPass)"
    }
    """
    When method post
    Then status 200

    # login correcto
    Given path 'login'
    And request
    """
    {
      "username": "#(dynamicUser)",
      "password": "#(dynamicPass)"
    }
    """
    When method post
    Then status 200

    * print response

    * assert response.contains('Auth_token:')

  Scenario: Usuario y contraseña incorrectos

    * def dynamicUser = 'user' + java.lang.System.currentTimeMillis()
    * def dynamicPass = 'calidad1'

    # crear usuario válido
    Given path 'signup'
    And request
    """
    {
      "username": "#(dynamicUser)",
      "password": "#(dynamicPass)"
    }
    """
    When method post
    Then status 200

    # password incorrecta
    Given path 'login'
    And request
    """
    {
      "username": "#(dynamicUser)",
      "password": "claveIncorrecta"
    }
    """
    When method post
    Then status 200

    * print response

    * match response.errorMessage == 'Wrong password.'