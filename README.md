 <img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=260&section=header&text=Apellidos%20Ordenados&desc=Bienvenidos%20usuarios%20a%20mi%20proyecto&fontSize=43&fontColor=ffffff&descSize=18&fontAlignY=38&descAlignY=58&animation=fadeIn"/>

<p align="justify">Este proyecto, llamado <b>apellidos ordenados</b>, fue desarrollado en <b>pseint</b> como un ejercicio práctico para fortalecer la lógica de programación mediante la creación de un sistema de gestión de apellidos desde la consola. El programa cuenta con un menú principal de ocho opciones que permite <b>registrar, editar, eliminar, buscar, listar y consultar los detalles</b> de los apellidos registrados, además de generar estadísticas generales sobre la cantidad de letras de cada apellido. Cada registro almacena información como el apellido, la cantidad de letras, la inicial, el tipo de apellido, el origen y el estado, utilizando siete arreglos de datos y un arreglo adicional para los identificadores, todos con una capacidad de <b>100 posiciones</b>. Durante su desarrollo se aplicaron conceptos fundamentales de programación, como variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, además de procesos para buscar, modificar, eliminar y reorganizar registros. Este proyecto permite poner en práctica los conocimientos adquiridos en pseint y sirve como base para desarrollar sistemas de gestión más avanzados utilizando otros lenguajes y tecnologías.</p>

<h2 align="center">⚙️ Funcionamiento del menú principal</h2>

### ➕ Registrar apellido

<p align="justify">La opción <b>1) registrar apellido</b> permite agregar un nuevo apellido al sistema. Al seleccionar esta opción, el programa asigna un identificador utilizando el arreglo <b>id</b> y la variable <b>siguienteID</b>, que aumenta en uno después de cada asignación. A continuación, solicita el <b>apellido, la cantidad de letras, la inicial, el tipo de apellido, el origen y el estado</b>. Cada dato se almacena en la posición correspondiente de su respectivo arreglo, utilizando el valor actual de <b>totalApellidos + 1</b>. Una vez introducida la información, el programa incrementa <b>totalApellidos</b> en uno y muestra el mensaje <b>"apellido registrado correctamente."</b>. El código utiliza arreglos de 100 posiciones, pero no comprueba si existe espacio disponible antes de registrar un nuevo apellido.</p>

### ✏️ Editar apellido

<p align="justify">La opción <b>2) editar apellido</b> permite modificar la información de un apellido registrado. Primero, el programa comprueba si la variable <b>totalApellidos</b> es igual a cero. Si no existen registros, muestra el mensaje <b>"no hay apellidos registrados."</b>. En caso contrario, presenta una lista con el ID, apellido, cantidad de letras, inicial, tipo de apellido, origen y estado de cada registro. Después, solicita el ID del apellido que se desea editar e inicializa la variable lógica <b>encontrado</b> con el valor <b>falso</b>. Mediante un ciclo <b>para</b>, recorre los registros y compara sus identificadores con el valor introducido. Cuando encuentra una coincidencia, cambia <b>encontrado</b> a <b>verdadero</b> y solicita nuevamente todos los datos del apellido, excepto el ID, que se conserva. Finalmente, muestra el mensaje <b>"apellido editado correctamente."</b>. Si ningún identificador coincide, presenta el mensaje <b>"no se encontró un apellido con ese id."</b>.</p>

### 🗑️ Eliminar apellido

<p align="justify">La opción <b>3) eliminar apellido</b> permite eliminar un registro mediante su ID. Antes de comenzar, el programa comprueba si existen apellidos registrados. Si la lista está vacía, muestra el mensaje <b>"no hay apellidos registrados."</b>. Si existen registros, presenta una lista con sus datos y solicita el ID del apellido que se desea eliminar. A continuación, inicializa la variable <b>encontrado</b> con el valor <b>falso</b> y recorre los identificadores mediante un ciclo <b>para</b>. Cuando encuentra una coincidencia, cambia la variable a <b>verdadero</b> y comprueba si el registro seleccionado se encuentra antes de la última posición. Si es así, utiliza un segundo ciclo controlado por <b>j</b> para desplazar una posición hacia la izquierda los datos de los arreglos <b>id, apellido, cantidadLetras, inicial, tipoApellido, origen y estado</b>. Después, disminuye <b>totalApellidos</b> en uno y muestra el mensaje <b>"apellido eliminado correctamente."</b>. El código no limpia expresamente la última posición después del desplazamiento y continúa ejecutando el ciclo de búsqueda, por lo que la reducción de <b>totalApellidos</b> durante el recorrido puede afectar su comportamiento. Si no encuentra el ID solicitado, muestra el mensaje <b>"no se encontró un apellido con ese id."</b>.</p>

### 🔎 Buscar apellido

<p align="justify">La opción <b>4) buscar apellido</b> permite localizar un registro mediante su identificador. Primero, el programa comprueba si existen apellidos registrados. Si no hay datos, muestra el mensaje <b>"no hay apellidos registrados."</b>. En caso contrario, solicita el ID que se desea buscar e inicializa la variable lógica <b>encontrado</b> con el valor <b>falso</b>. Después, utiliza un ciclo <b>para</b> para recorrer los identificadores almacenados en el arreglo <b>id</b>. Cuando encuentra una coincidencia, cambia la variable a <b>verdadero</b>, muestra el mensaje <b>"datos encontrados"</b> y presenta el ID, apellido, cantidad de letras, inicial, tipo de apellido, origen y estado. Si termina el recorrido sin encontrar el identificador, muestra el mensaje <b>"no se encontró un apellido con ese id."</b>. La búsqueda se realiza mediante el ID y no mediante el nombre del apellido.</p>

### 📋 Listar apellidos

<p align="justify">La opción <b>5) listar apellidos</b> permite visualizar todos los registros almacenados. Antes de mostrar la información, el programa comprueba si <b>totalApellidos</b> es igual a cero. Si no existen registros, presenta el mensaje <b>"no hay apellidos registrados."</b>. Si hay datos disponibles, muestra el encabezado <b>"datos registrados"</b> y utiliza un ciclo <b>para</b> para recorrer las posiciones desde la primera hasta la última ocupada según el contador <b>totalApellidos</b>. Durante el recorrido, presenta el ID, apellido, cantidad de letras, inicial, tipo de apellido, origen y estado de cada registro. Esta opción facilita consultar la información general de los apellidos sin tener que buscarlos individualmente.</p>

### 📄 Ver detalles del apellido

<p align="justify">La opción <b>6) ver detalles del apellido</b> permite consultar la información completa de un registro específico. Primero, el programa comprueba si existen apellidos registrados. Si no hay datos, muestra el mensaje <b>"no hay apellidos registrados."</b>. En caso contrario, solicita el ID del apellido que se desea consultar e inicializa la variable <b>encontrado</b> con el valor <b>falso</b>. Mediante un ciclo <b>para</b>, recorre los registros y compara los identificadores. Cuando encuentra una coincidencia, cambia la variable a <b>verdadero</b> y muestra los datos en líneas separadas: ID, apellido, cantidad de letras, inicial, tipo de apellido, origen y estado. Si finaliza el recorrido sin encontrar el identificador, presenta el mensaje <b>"no se encontró un apellido con ese id."</b>. Esta opción permite visualizar los datos de un apellido de forma más detallada y organizada.</p>

### 📊 Mostrar estadísticas

<p align="justify">La opción <b>7) mostrar estadísticas</b> permite obtener información general sobre los apellidos registrados y la cantidad de letras almacenada para cada uno. Primero, el programa comprueba si existen registros. Si no hay apellidos, muestra el mensaje <b>"no hay apellidos registrados."</b>. Si existen datos, inicializa la variable <b>sumaLetras</b> en cero y establece <b>mayorLetras</b> y <b>menorLetras</b> con el valor de <b>cantidadLetras[1]</b>. Después, utiliza un ciclo <b>para</b> para recorrer los registros, acumular las cantidades de letras y comparar cada valor con el máximo y el mínimo actuales. Al terminar el recorrido, calcula <b>promedioLetras</b> dividiendo la suma total entre <b>totalApellidos</b>. Finalmente, muestra el total de apellidos registrados, el promedio de letras, la mayor cantidad de letras y la menor cantidad de letras. Estas estadísticas dependen de los valores introducidos manualmente en el campo <b>cantidadLetras</b>.</p>

### 🚪 Salir del menú principal

<p align="justify">La opción <b>8) salir</b> permite finalizar la ejecución del programa. Al seleccionarla, se muestra el mensaje <b>"gracias por utilizar apellidos ordenados."</b>. El menú principal está implementado mediante una estructura repetitiva <b>repetir ... hasta que</b>, cuya condición de salida es <b>opcion = 8</b>. Por lo tanto, cuando el usuario selecciona la opción 8, el ciclo termina y el algoritmo finaliza. Si se introduce un número que no corresponde a las opciones disponibles, el bloque <b>de otro modo</b> muestra el mensaje <b>"opción no válida."</b>.</p>

<h2 align="center">🧠 Temas aplicados en el proyecto</h2>

### 📦 Variables

<p align="justify">En este proyecto se utilizan variables para controlar el menú principal, contar los apellidos registrados, asignar identificadores, recorrer los arreglos, buscar registros y calcular estadísticas. Cada variable cumple una función específica dentro de las operaciones de gestión de apellidos.</p>

🔢 **Opcion:** Almacena la opción seleccionada por el usuario en el menú principal.

📊 **TotalApellidos:** Guarda la cantidad actual de apellidos registrados.

🔄 **I:** Funciona como contador para recorrer los registros durante las operaciones de edición, eliminación, búsqueda, listado, consulta y estadísticas.

🔁 **J:** Controla el desplazamiento de los datos cuando se elimina un apellido.

🆔 **SiguienteID:** Almacena el siguiente identificador que se asignará a un nuevo apellido.

🔎 **IdBuscar:** Guarda el identificador introducido por el usuario para localizar un registro.

✅ **Encontrado:** Variable lógica que indica si se encontró el ID solicitado.

🔠 **CantidadLetras:** Variable utilizada como nombre del arreglo que almacena la cantidad de letras de cada apellido.

📈 **SumaLetras:** Acumula las cantidades de letras de los apellidos registrados para calcular el promedio.

⬆️ **MayorLetras:** Almacena la mayor cantidad de letras encontrada durante el cálculo de estadísticas.

⬇️ **MenorLetras:** Almacena la menor cantidad de letras encontrada durante el cálculo de estadísticas.

📊 **PromedioLetras:** Guarda el resultado de dividir la suma de las cantidades de letras entre el total de apellidos registrados.

### 🗃️ Arreglos

<p align="justify">El proyecto utiliza ocho arreglos paralelos, cada uno con una capacidad declarada de <b>100 posiciones</b>. Todos utilizan el mismo índice para relacionar los datos de un mismo apellido. Por ejemplo, la información almacenada en la posición <b>1</b> se encuentra distribuida entre <b>id[1], apellido[1], cantidadLetras[1], inicial[1], tipoApellido[1], origen[1] y estado[1]</b>. Esta organización facilita registrar, consultar, editar, listar y eliminar los apellidos manteniendo relacionados sus datos.</p>

🆔 **Id[100]:** Almacena los identificadores asignados a los apellidos.

📝 **Apellido[100]:** Guarda los apellidos registrados.

🔠 **CantidadLetras[100]:** Almacena la cantidad de letras indicada para cada apellido.

🔤 **Inicial[100]:** Guarda la inicial introducida para cada apellido.

📚 **TipoApellido[100]:** Almacena el tipo de apellido.

🌎 **Origen[100]:** Guarda el origen indicado para cada apellido.

📌 **Estado[100]:** Almacena el estado de cada registro.

### 🔀 Estructuras condicionales

<p align="justify">En el proyecto se utilizan las estructuras <b>si</b> y <b>sino</b> para comprobar si existen registros antes de ejecutar determinadas operaciones, comparar los identificadores introducidos con los almacenados y determinar si se encontró un apellido. También se utilizan condiciones para controlar el desplazamiento de los datos durante la eliminación, comprobando si la posición seleccionada es menor que el total de apellidos registrados. En las estadísticas, las condiciones permiten actualizar los valores de la mayor y menor cantidad de letras según las comparaciones realizadas durante el recorrido.</p>

### 🔄 Estructuras repetitivas

<p align="justify">El programa utiliza los ciclos <b>para</b> y <b>repetir ... hasta que</b>. Los ciclos <b>para</b> permiten recorrer los arreglos para mostrar, buscar, editar y consultar los registros, así como calcular las estadísticas. Durante la eliminación, un ciclo adicional desplaza los datos de las posiciones posteriores para reorganizar los registros. Por otro lado, el ciclo <b>repetir ... hasta que</b> mantiene activo el menú principal y permite ejecutar distintas operaciones hasta que el usuario selecciona la opción 8.</p>

### 🎯 Estructura según

<p align="justify">La estructura <b>segun</b> evalúa el valor almacenado en la variable <b>opcion</b> y ejecuta las instrucciones correspondientes a la selección del usuario. El programa contiene ocho casos: registrar apellido, editar apellido, eliminar apellido, buscar apellido, listar apellidos, ver detalles del apellido, mostrar estadísticas y salir. Además, incluye el bloque <b>de otro modo</b>, que presenta el mensaje <b>"opción no válida."</b> cuando el número introducido no coincide con ninguna de las opciones definidas.</p>

### 🔢 Dimensionamiento de arreglos

<p align="justify">Para almacenar la información, el programa utiliza la instrucción <b>dimension</b> y declara ocho arreglos de <b>100 posiciones</b>. Esta capacidad define el espacio reservado para los identificadores y los datos de los apellidos. La variable <b>totalApellidos</b> controla cuántos registros se consideran activos durante las operaciones. Sin embargo, el código no incluye una comprobación que impida superar las 100 posiciones, por lo que la capacidad declarada no equivale a una validación de límite implementada.</p>

### 🔄 Reorganización de registros

<p align="justify">La reorganización se realiza durante la eliminación de un apellido. Cuando se encuentra el ID solicitado, el programa comprueba si el registro está antes de la última posición ocupada. Si se cumple esta condición, el ciclo controlado por <b>j</b> copia los valores de cada posición siguiente sobre la posición actual en los siete arreglos de datos. De esta forma, los registros posteriores se desplazan hacia la izquierda para mantener la continuidad de la información. Después, la variable <b>totalApellidos</b> disminuye en uno. El código no borra expresamente los valores de la última posición y modifica el total mientras continúa recorriendo el ciclo de búsqueda.</p>

<h2 align="center">¿Cómo se implementaron las operaciones crud en el proyecto?</h2>

<p align="justify">Las operaciones <b>crud</b> se distribuyen entre las opciones del menú principal para permitir administrar los apellidos registrados. La operación <b>crear</b> corresponde a <b>registrar apellido</b>, donde se asigna un ID y se almacenan los datos en los arreglos. La operación <b>leer</b> se realiza mediante <b>buscar apellido, listar apellidos y ver detalles del apellido</b>, que permiten consultar los registros mediante su identificador o mostrar la información general. La operación <b>actualizar</b> corresponde a <b>editar apellido</b>, donde se modifican los campos de un registro existente. Finalmente, la operación <b>eliminar</b> corresponde a <b>eliminar apellido</b>, que desplaza los datos posteriores y reduce el contador de registros. Todas estas operaciones utilizan arreglos, variables, estructuras condicionales y ciclos para gestionar la información durante la ejecución del programa.</p>

<h2 align="center">Diagrama de flujo del proyecto</h2>

<img src="./apellidos_ordenados.png" alt="diagrama de flujo de apellidos ordenados" width="100%">

<h2 align="center">🛡️ Validaciones del programa</h2>

### 📭 No existen apellidos registrados

<p align="justify">Esta comprobación se utiliza en las opciones de <b>editar, eliminar, buscar, listar, ver detalles y mostrar estadísticas</b>. El programa verifica si la variable <b>totalApellidos</b> es igual a <b>0</b>. Si no existen registros, muestra el mensaje <b>"no hay apellidos registrados."</b> y no continúa con la operación que requiere información almacenada. Esta comprobación permite evitar el procesamiento de registros cuando el sistema está vacío.</p>

### ❌ Apellido no encontrado

<p align="justify">Esta comprobación se utiliza en las operaciones de <b>editar, eliminar, buscar y ver detalles del apellido</b>. El programa inicializa la variable lógica <b>encontrado</b> con el valor <b>falso</b> y recorre los identificadores almacenados en el arreglo <b>id</b>. Cuando encuentra una coincidencia con el ID introducido, cambia la variable a <b>verdadero</b> y ejecuta la operación correspondiente. Si al finalizar el recorrido la variable continúa siendo <b>falso</b>, muestra el mensaje <b>"no se encontró un apellido con ese id."</b>. La búsqueda se realiza mediante el identificador y no mediante el texto del apellido.</p>

### 🆔 Asignación de identificadores

<p align="justify">El programa utiliza la variable <b>siguienteID</b> para asignar un identificador a cada nuevo registro. Después de guardar el ID en el arreglo <b>id</b>, incrementa la variable en uno para preparar el siguiente identificador. Cuando se elimina un apellido, los identificadores de los registros restantes se desplazan junto con los demás datos, pero no se renumeran. El código no incluye una validación adicional para comprobar la unicidad de los identificadores, ya que su asignación se controla mediante la variable <b>siguienteID</b>.</p>

### ⚠️ Capacidad de los arreglos

<p align="justify">Los arreglos del programa se dimensionan con <b>100 posiciones</b>, pero la opción de registro no comprueba si <b>totalApellidos</b> ha alcanzado ese límite antes de guardar un nuevo apellido. Por tanto, aunque existe una capacidad declarada, no se ha implementado una validación que impida registrar más de 100 elementos. El funcionamiento con una cantidad superior al límite dependerá del tratamiento de los arreglos por parte del entorno de PSeInt.</p>

### 🔠 Datos del apellido

<p align="justify">Durante el registro y la edición, el programa solicita la cantidad de letras y la inicial como datos independientes. No calcula automáticamente la longitud del apellido ni extrae su primera letra. Tampoco comprueba que la cantidad de letras coincida con el texto introducido o que la inicial corresponda a la primera letra del apellido. De igual forma, no valida los valores ingresados para el tipo de apellido, el origen o el estado. Estos campos se almacenan tal como los introduce el usuario.</p>

### 📊 Cálculo de estadísticas

<p align="justify">Antes de calcular las estadísticas, el programa comprueba que exista al menos un apellido registrado. Después, utiliza el primer valor del arreglo <b>cantidadLetras</b> para inicializar los valores máximo y mínimo, recorre los registros y acumula las cantidades para calcular el promedio. Los resultados dependen de los valores almacenados manualmente en el arreglo, por lo que no se verifica que sean coherentes con la longitud real de cada apellido.</p>

### ⚠️ Opción inválida

<p align="justify">La estructura <b>segun</b> incluye el bloque <b>de otro modo</b>, que muestra el mensaje <b>"opción no válida."</b> cuando el usuario introduce un número que no coincide con las opciones del menú. La condición del ciclo principal establece que el programa finaliza cuando <b>opcion = 8</b>, por lo que las demás opciones inválidas no terminan por sí mismas la ejecución del menú.</p>

<h2 align="center">🎯 Objetivo del proyecto</h2>

<p align="justify">El objetivo principal de este proyecto es fortalecer la <b>lógica de programación</b> mediante el desarrollo de un sistema de gestión de apellidos en <b>pseint</b>. A través de su construcción se busca aplicar los conocimientos adquiridos sobre variables, arreglos, estructuras condicionales, ciclos repetitivos y estructuras de selección, integrándolos para resolver un problema de manera organizada. Además, el proyecto permite comprender cómo registrar, consultar, modificar y eliminar información almacenada en arreglos paralelos, así como realizar cálculos estadísticos básicos a partir de los datos registrados. De esta manera, se establece una base para desarrollar sistemas de gestión más completos utilizando otros lenguajes y tecnologías.</p>

<img width="100%" src="https://capsule-render.vercel.app/api?type=waving&color=0:007ACC,100:5DADE2&height=110&section=footer&text=%C2%A9%202026%20%7C%20L%C3%B3gica%20de%20programaci%C3%B3n%20hecha%20en%20pseint%20%7C%20apellidos%20ordenados&fontSize=14&fontColor=FFFFFF&fontAlignY=87.5"/>