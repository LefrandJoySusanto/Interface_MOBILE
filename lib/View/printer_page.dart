import 'package:flutter/material.dart';
import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import '../Model/training_event_detail.dart';

class PrinterPage extends StatefulWidget {
  final EventDetail event;

  const PrinterPage({super.key, required this.event});

  @override
  State<PrinterPage> createState() => _PrinterPageState();
}

class _PrinterPageState extends State<PrinterPage> {
  final BlueThermalPrinter printer = BlueThermalPrinter.instance;
  BluetoothDevice? selectedDevice;
  List<BluetoothDevice> devices = [];

  @override
  void initState() {
    super.initState();
    _getDevices();
  }

  Future<void> _getDevices() async {
    devices = await printer.getBondedDevices();
    setState(() {});
  }

  Future<void> _print() async {
    if (selectedDevice == null) return;

    await printer.connect(selectedDevice!);

    printer.printNewLine();
    printer.printCustom('TRAINING EVENT', 3, 1);
    printer.printNewLine();

    _printRow('Event ID', widget.event.idEvent);
    _printRow(
      'Status',
      _calculateStatus(
        widget.event.tglMulai,
        widget.event.tglAkhir,
      ),
    );
    _printRow(
      'Date',
      '${widget.event.tglMulai} - ${widget.event.tglAkhir}',
    );
    _printRow('Location', widget.event.lokasi);
    _printRow('Trainer', widget.event.trainerName);
    _printRow(
      'Trainees',
      widget.event.employees.length.toString(),
    );

    printer.printNewLine();
    printer.printCustom('-----------------------------', 1, 1);
    printer.printCustom('LIST OF TRAINEES', 2, 0);

    for (int i = 0; i < widget.event.employees.length; i++) {
      printer.printCustom(
        '${i + 1}. ${widget.event.employees[i].name}',
        1,
        0,
      );
    }

    printer.printNewLine();
    printer.paperCut();
  }

  void _printRow(String label, String value) {
    printer.printLeftRight(
      label,
      value,
      1,
    );
  }

  String _calculateStatus(String start, String end) {
    final now = DateTime.now();
    final startDate = DateTime.parse(start);
    final endDate = DateTime.parse(end);

    if (now.isBefore(startDate)) return 'Scheduled';
    if (now.isAfter(endDate)) return 'Finished';
    return 'Running';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Printer Setting')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            DropdownButtonFormField<BluetoothDevice>(
              decoration: const InputDecoration(
                labelText: 'Select Printer',
                border: OutlineInputBorder(),
              ),
              items: devices
                  .map(
                    (d) => DropdownMenuItem(
                  value: d,
                  child: Text(d.name ?? d.address!),
                ),
              )
                  .toList(),
              onChanged: (d) => setState(() => selectedDevice = d),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.print),
                label: const Text('INITIALIZE & PRINT'),
                onPressed: _print,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
