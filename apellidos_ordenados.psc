Algoritmo apellidos_ordenados
	Definir opcion, totalApellidos Como Entero
	Definir i, j Como Entero
	Definir idBuscar Como Entero
	Definir siguienteID Como Entero
	Definir encontrado Como Logico
	Definir id Como Entero
	Definir apellido Como Caracter
	Definir cantidadLetras Como Entero
	Definir inicial Como Caracter
	Definir tipoApellido Como Caracter
	Definir origen Como Caracter
	Definir estado Como Caracter
	Dimension id[100]
	Dimension apellido[100]
	Dimension cantidadLetras[100]
	Dimension inicial[100]
	Dimension tipoApellido[100]
	Dimension origen[100]
	Dimension estado[100]
	totalApellidos <- 0
	siguienteID <- 1
	//----------------------------------------//
	//--|menu_principal_apellidos_ordenados|--//
	//----------------------------------------//
	Repetir
		Escribir "menu principal apellidos ordenados"
		Escribir "1) registrar apellido"
		Escribir "2) editar apellido"
		Escribir "3) eliminar apellido"
		Escribir "4) buscar apellido"
		Escribir "5) listar apellidos"
		Escribir "6) ver detalles del apellido"
		Escribir "7) mostrar estadisticas"
		Escribir "8) salir"
		Escribir "seleccione una opcion:"
		Leer opcion
		Segun opcion Hacer
			//------------------------//
			//--|registrar_apellido|--//
			//------------------------//
			1:
				Escribir "registrar apellido"
				id[totalApellidos+1] <- siguienteID
				siguienteID <- siguienteID + 1
				Escribir "id asignado: ", id[totalApellidos+1]
				Escribir "ingrese el apellido:"
				Leer apellido[totalApellidos+1]
				Escribir "ingrese la cantidad de letras:"
				Leer cantidadLetras[totalApellidos+1]
				Escribir "ingrese la inicial:"
				Leer inicial[totalApellidos+1]
				Escribir "ingrese el tipo de apellido:"
				Leer tipoApellido[totalApellidos+1]
				Escribir "ingrese el origen:"
				Leer origen[totalApellidos+1]
				Escribir "ingrese el estado:"
				Leer estado[totalApellidos+1]
				totalApellidos <- totalApellidos + 1
				Escribir "apellido registrado correctamente."
			//---------------------//
			//--|editar_apellido|--//
			//---------------------//
			2:
				Escribir "editar apellido"
				Si totalApellidos = 0 Entonces
					Escribir "no hay apellidos registrados."
				SiNo
					Escribir "datos registrados a editar"
					Para i <- 1 Hasta totalApellidos Hacer
						Escribir id[i], " | ", apellido[i], " | ", cantidadLetras[i], " | ", inicial[i], " | ", tipoApellido[i], " | ", origen[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id del apellido:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalApellidos Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "ingrese el nuevo apellido:"
							Leer apellido[i]
							Escribir "ingrese la nueva cantidad de letras:"
							Leer cantidadLetras[i]
							Escribir "ingrese la nueva inicial:"
							Leer inicial[i]
							Escribir "ingrese el nuevo tipo de apellido:"
							Leer tipoApellido[i]
							Escribir "ingrese el nuevo origen:"
							Leer origen[i]
							Escribir "ingrese el nuevo estado:"
							Leer estado[i]
							Escribir "apellido editado correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró un apellido con ese id."
					FinSi
				FinSi
			//-----------------------//
			//--|eliminar_apellido|--//
			//-----------------------//
			3:
				Escribir "eliminar apellido"
				Si totalApellidos = 0 Entonces
					Escribir "no hay apellidos registrados."
				SiNo
					Escribir "datos registrados a eliminar"
					Para i <- 1 Hasta totalApellidos Hacer
						Escribir id[i], " | ", apellido[i], " | ", cantidadLetras[i], " | ", inicial[i], " | ", tipoApellido[i], " | ", origen[i], " | ", estado[i]
					FinPara
					Escribir "ingrese el id del apellido:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalApellidos Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Si i < totalApellidos Entonces
								Para j <- i Hasta totalApellidos - 1 Hacer
									id[j] <- id[j+1]
									apellido[j] <- apellido[j+1]
									cantidadLetras[j] <- cantidadLetras[j+1]
									inicial[j] <- inicial[j+1]
									tipoApellido[j] <- tipoApellido[j+1]
									origen[j] <- origen[j+1]
									estado[j] <- estado[j+1]
								FinPara
							FinSi
							totalApellidos <- totalApellidos - 1
							Escribir "apellido eliminado correctamente."
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró un apellido con ese id."
					FinSi
				FinSi
			//---------------------//
			//--|buscar_apellido|--//
			//---------------------//
			4:
				Escribir "buscar apellido"
				Si totalApellidos = 0 Entonces
					Escribir "no hay apellidos registrados."
				SiNo
					Escribir "ingrese el id del apellido:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalApellidos Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "datos encontrados"
							Escribir id[i], " | ", apellido[i], " | ", cantidadLetras[i], " | ", inicial[i], " | ", tipoApellido[i], " | ", origen[i], " | ", estado[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró un apellido con ese id."
					FinSi
				FinSi
			//----------------------//
			//--|listar_apellidos|--//
			//----------------------//
			5:
				Escribir "listar apellidos"
				Si totalApellidos = 0 Entonces
					Escribir "no hay apellidos registrados."
				SiNo
					Escribir "datos registrados"
					Para i <- 1 Hasta totalApellidos Hacer
						Escribir id[i], " | ", apellido[i], " | ", cantidadLetras[i], " | ", inicial[i], " | ", tipoApellido[i], " | ", origen[i], " | ", estado[i]
					FinPara
				FinSi
			//---------------------------//
			//--|ver_detalles_apellido|--//
			//---------------------------//
			6:
				Escribir "ver detalles del apellido"
				Si totalApellidos = 0 Entonces
					Escribir "no hay apellidos registrados."
				SiNo
					Escribir "ingrese el id del apellido:"
					Leer idBuscar
					encontrado <- Falso
					Para i <- 1 Hasta totalApellidos Hacer
						Si id[i] = idBuscar Entonces
							encontrado <- Verdadero
							Escribir "detalles del apellido"
							Escribir "id: ", id[i]
							Escribir "apellido: ", apellido[i]
							Escribir "cantidad de letras: ", cantidadLetras[i]
							Escribir "inicial: ", inicial[i]
							Escribir "tipo de apellido: ", tipoApellido[i]
							Escribir "origen: ", origen[i]
							Escribir "estado: ", estado[i]
						FinSi
					FinPara
					Si encontrado = Falso Entonces
						Escribir "no se encontró un apellido con ese id."
					FinSi
				FinSi
			//--------------------------//
			//--|mostrar_estadisticas|--//
			//--------------------------//
			7:
				Escribir "mostrar estadisticas"
				Si totalApellidos = 0 Entonces
					Escribir "no hay apellidos registrados."
				SiNo
					sumaLetras <- 0
					mayorLetras <- cantidadLetras[1]
					menorLetras <- cantidadLetras[1]
					Para i <- 1 Hasta totalApellidos Hacer
						sumaLetras <- sumaLetras + cantidadLetras[i]
						Si cantidadLetras[i] > mayorLetras Entonces
							mayorLetras <- cantidadLetras[i]
						FinSi
						Si cantidadLetras[i] < menorLetras Entonces
							menorLetras <- cantidadLetras[i]
						FinSi
					FinPara
					promedioLetras <- sumaLetras / totalApellidos
					Escribir "estadistica general"
					Escribir "total de apellidos: ", totalApellidos
					Escribir "promedio de letras: ", promedioLetras
					Escribir "mayor cantidad de letras: ", mayorLetras
					Escribir "menor cantidad de letras: ", menorLetras
				FinSi
			//------------------------------//
			//--|salir_del_menu_principal|--//
			//------------------------------//
			8:
				Escribir "gracias por utilizar apellidos ordenados."
			De Otro Modo:
				Escribir "opción no válida."
		FinSegun
	Hasta Que opcion = 8
FinAlgoritmo