// Sebastian Pérez - MATRICULA
// Archivo 3 de 3 con nombre y matrícula visibles en el código.

import 'dart:io';
import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/evento.dart';
import 'agregar_evento_screen.dart';
import 'detalle_evento_screen.dart';

class ListaEventosScreen extends StatefulWidget {
  const ListaEventosScreen({super.key});

  @override
  State<ListaEventosScreen> createState() => _ListaEventosScreenState();
}

class _ListaEventosScreenState extends State<ListaEventosScreen> {
  List<Evento> eventos = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarEventos();
  }

  Future<void> cargarEventos() async {
    final data = await DatabaseHelper.instance.obtenerEventos();
    setState(() {
      eventos = data;
      cargando = false;
    });
  }

  Future<void> irAgregarEvento() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AgregarEventoScreen()),
    );
    cargarEventos();
  }

  Future<void> eliminarEvento(int id) async {
    await DatabaseHelper.instance.eliminarEvento(id);
    cargarEventos();
  }

  Future<void> confirmarEliminacion(int id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Confirmar eliminación'),
        content: const Text('¿Estás seguro de que deseas eliminar este evento?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await eliminarEvento(id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Evento eliminado correctamente'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Eventos 911'),
        centerTitle: true,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : eventos.isEmpty
              ? const Center(
                  child: Text('No hay eventos registrados'),
                )
              : ListView.builder(
                  itemCount: eventos.length,
                  itemBuilder: (context, index) {
                    final evento = eventos[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: ListTile(
                        leading: evento.fotoPath.isNotEmpty
                            ? Image.file(
                                File(evento.fotoPath),
                                width: 60,
                                height: 60,
                                fit: BoxFit.cover,
                              )
                            : const Icon(Icons.image_not_supported),
                        title: Text(evento.titulo),
                        subtitle: Text(evento.fecha),
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetalleEventoScreen(evento: evento),
                            ),
                          );
                          cargarEventos();
                        },
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            confirmarEliminacion(evento.id!);
                          },
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: irAgregarEvento,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}