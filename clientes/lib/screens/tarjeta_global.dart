// Modelo y almacenamiento temporal de tarjetas usadas por el cliente.
class Tarjeta {
  final String nombre;
  final String numero;
  final String vencimiento;
  final String cvv;

  Tarjeta({
    required this.nombre,
    required this.numero,
    required this.vencimiento,
    required this.cvv,
  });

  String get ultimoBloque {
    if (numero.length < 4) {
      return numero;
    }
    return numero.substring(numero.length - 4);
  }
}


// Clase global que mantiene las tarjetas guardadas dentro de la app.
class TarjetaGlobal {
  static final List<Tarjeta> _tarjetas = [];

  static List<Tarjeta> get tarjetas => List.unmodifiable(_tarjetas);

  static bool get tieneTarjetas => _tarjetas.isNotEmpty;

  static Tarjeta? get ultimaTarjeta =>
      _tarjetas.isEmpty ? null : _tarjetas.last;

  static void agregarTarjeta(Tarjeta tarjeta) {
    _tarjetas.add(tarjeta);
  }

  static void eliminarTarjeta(int index) {
    if (index >= 0 && index < _tarjetas.length) {
      _tarjetas.removeAt(index);
    }
  }

  static void vaciarTarjetas() {
    _tarjetas.clear();
  }
}
