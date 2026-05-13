***Proyecto: Pruebas API con Karate para DemoBlaze

Este proyecto automatiza pruebas funcionales sobre los servicios REST de DemoBlaze, utilizando el framework Karate y Maven.

******Tecnologías utilizadas

- Java 17
- Maven 3.9+
- Karate Framework 1.4.0
- JUnit 5
- REST API Testing
- Git / GitHub

******Instalación y ejecución
1. Clonar repositorio
git clone https://github.com/Celeroldan/demoblaze-api-test
2. Abrir el proyecto

Abrir el proyecto en IntelliJ IDEA o Visual Studio Code.

3. Verificar Java y Maven
Verificar Java
java -version
Verificar Maven
mvn -versión

******Ejecutar pruebas

Desde la raíz del proyecto ejecutar:

mvn clean test
Resultado esperado: BUILD SUCCESS

******Reportes

Karate genera reportes HTML automáticos en:target/karate-reports/
Reporte principal: target/karate-reports/karate-summary.html
Abrir el archivo HTML en navegador para visualizar resultados.

*************Hallazgos importantes
La API de DemoBlaze devuelve código HTTP 200 incluso en errores funcionales.
Algunas respuestas exitosas retornan strings en lugar de JSON.
Signup exitoso retorna string vacío serializado.
Login exitoso retorna un token en formato string.
Los escenarios fueron adaptados al comportamiento real de la API.
