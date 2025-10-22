// import 'dart:io';

// void main() {
//   List<Map<String, dynamic>> productos = [];// Lista para almacenar los productos

//   bool salir = false;// Variable para controlar el bucle principal
  
//   while (!salir) {
//     print('SELECCIONE UNA OPCIÓN: ');
//     print('1. Agregar producto');
//     print('2. Listar productos');
//     print('3. Actualizar producto');
//     print('4. Eliminar producto');
//     print('5. Salir');
//     String? opcion = stdin.readLineSync();

//     switch (opcion) {
//       case '1':
//         // AGREGAR PRODUCTO
//         print('\n--- AGREGAR PRODUCTO ---');
//         stdout.write('Nombre del producto: ');
//         String? nombre = stdin.readLineSync();

//         stdout.write('Precio: ');
//         String? precioTexto = stdin.readLineSync();
//         double precio = double.parse(precioTexto!);

//         stdout.write('Cantidad disponible: ');
//         String? cantidadTexto = stdin.readLineSync();
//         int cantidad = int.parse(cantidadTexto!);

//         Map<String, dynamic> producto = {
//           'nombre': nombre,
//           'precio': precio,
//           'cantidad': cantidad
//         };

//         productos.add(producto);
//         print('Producto agregado correctamente.\n');
//         break;

//       case '2':
//         // LISTAR PRODUCTOS
//         print('LISTA DE PRODUCTOS');
//         if (productos.isEmpty) {
//           print('No hay productos registrados.\n');
//         } else {
//           for (int i = 0; i < productos.length; i++) {
//             print(
//                 '${i + 1}. Nombre: ${productos[i]['nombre']} | Precio: \$${productos[i]['precio']} | Cantidad: ${productos[i]['cantidad']}');
//           }
//           print('');
//         }
//         break;

//       case '3':
//         // ACTUALIZAR PRODUCTO
//         print('\n--- ACTUALIZAR PRODUCTO ---');
//         if (productos.isEmpty) {
//           print('⚠️ No hay productos para actualizar.\n');
//         } else {
//           for (int i = 0; i < productos.length; i++) {
//             print('${i + 1}. ${productos[i]['nombre']}');
//           }
//           stdout.write('Ingrese el número del producto a actualizar: ');
//           int indice = int.parse(stdin.readLineSync()!) - 1;

//           if (indice >= 0 && indice < productos.length) {
//             stdout.write('Nuevo nombre (${productos[indice]['nombre']}): ');
//             String? nuevoNombre = stdin.readLineSync();
//             stdout.write('Nuevo precio (${productos[indice]['precio']}): ');
//             double nuevoPrecio =
//                 double.parse(stdin.readLineSync() ?? '${productos[indice]['precio']}');
//             stdout.write('Nueva cantidad (${productos[indice]['cantidad']}): ');
//             int nuevaCantidad =
//                 int.parse(stdin.readLineSync() ?? '${productos[indice]['cantidad']}');

//             productos[indice]['nombre'] =
//                 nuevoNombre!.isEmpty ? productos[indice]['nombre'] : nuevoNombre;
//             productos[indice]['precio'] = nuevoPrecio;
//             productos[indice]['cantidad'] = nuevaCantidad;

//             print('Producto actualizado correctamente.\n');
//           } else {
//             print('Número inválido.\n');
//           }
//         }
//         break;

//       case '4':
//         // ELIMINAR PRODUCTO
//         print('\n--- ELIMINAR PRODUCTO ---');
//         if (productos.isEmpty) {
//           print('⚠️ No hay productos para eliminar.\n');
//         } else {
//           for (int i = 0; i < productos.length; i++) {
//             print('${i + 1}. ${productos[i]['nombre']}');
//           }
//           stdout.write('Ingrese el número del producto a eliminar: ');
//           int indice = int.parse(stdin.readLineSync()!) - 1;

//           if (indice >= 0 && indice < productos.length) {
//             print('Producto eliminado: ${productos[indice]['nombre']}');
//             productos.removeAt(indice);
//             print('✅ Eliminado correctamente.\n'); 
//           } else {
//             print('Número inválido.\n');
//           }
//         }
//         break;

//       case '5':
//         print('Saliendo del programa...');
//         salir = true;
//         break;

//       default:
//         print('Opción no válida. Intente de nuevo.\n');
//     }
//   }
// }


import 'dart:io';

void main() {
  List<Map<String, dynamic>> productos = [];
  bool continuar = true;

  while (continuar) {
    print('\n===== MENÚ PRINCIPAL =====');
    print('1. Agregar producto');
    print('2. Listar productos');
    print('3. Actualizar1 producto');
    print('4. Eliminar producto');
    print('5. Salir');
    print('Seleccione una opción:');

    int opcion = int.parse(stdin.readLineSync()!);

    switch (opcion) {
      case 1:
        agregarProducto(productos);
        break;
      case 2:
        listarProductos(productos);
        break;
      case 3:
        actualizarProducto(productos);
        break;
      case 4:
        eliminarProducto(productos);
        break;
      case 5:
        print('Saliendo del programa...');
        continuar = false;
        break;
      default:
        print('Opción no válida, intenta de nuevo.');
    }
  }
}


void agregarProducto(List<Map<String, dynamic>> productos) {
  print('Ingrese el nombre del producto:');
  String nombre = stdin.readLineSync()!;

  print('Ingrese el precio:');
  double precio = double.parse(stdin.readLineSync()!);

  print('Ingrese la cantidad disponible:');
  int cantidad = int.parse(stdin.readLineSync()!);

  productos.add({
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  });

  print('Producto agregado correctamente.');
}

void listarProductos(List<Map<String, dynamic>> productos) {
  print('\n===== LISTA DE PRODUCTOS =====');
  if (productos.isEmpty) {
    print('No hay productos registrados.');
  } else {
    for (int i = 0; i < productos.length; i++) {
      print(
          '${i + 1}. ${productos[i]['nombre']} - \$${productos[i]['precio']} - Cantidad: ${productos[i]['cantidad']}');
    }
  }
}


void actualizarProducto(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('No hay productos para actualizar.');
    return;
  }

  listarProductos(productos);
  print('Ingrese el número del producto a actualizar:');
  int indice = int.parse(stdin.readLineSync()!) - 1;

  if (indice < 0 || indice >= productos.length) {
    print('Número inválido.');
  } else {
    print('Nuevo nombre (${productos[indice]['nombre']}):');
    String nuevoNombre = stdin.readLineSync()!;
    if (nuevoNombre.isNotEmpty) {
      productos[indice]['nombre'] = nuevoNombre;
    }

    print('Nuevo precio (${productos[indice]['precio']}):');
    String nuevoPrecio = stdin.readLineSync()!;
    if (nuevoPrecio.isNotEmpty) {
      productos[indice]['precio'] = double.parse(nuevoPrecio);
    }

    print('Nueva cantidad (${productos[indice]['cantidad']}):');
    String nuevaCantidad = stdin.readLineSync()!;
    if (nuevaCantidad.isNotEmpty) {
      productos[indice]['cantidad'] = int.parse(nuevaCantidad);
    }

    print('Producto actualizado correctamente.');
  }
}

void eliminarProducto(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print('No hay productos para eliminar.');
    return;
  }

  listarProductos(productos);
  print('Ingrese el número del producto a eliminar:');
  int indice = int.parse(stdin.readLineSync()!) - 1;

  if (indice < 0 || indice >= productos.length) {
    print('Número inválido.');
  } else {
    productos.removeAt(indice);
    print('Producto eliminado correctamente.');
  }
}
