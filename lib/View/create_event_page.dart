import 'package:flutter/material.dart';
import '../Model/training.dart';
import '../Model/employee.dart';
import '../Model/trainer.dart';
import '../Service/training_service.dart';
import '../Service/employee_service.dart';
import '../Service/event_service.dart';
import '../Service/trainer_service.dart';


class CreateEventPage extends StatefulWidget {
  const CreateEventPage({super.key});

  @override
  State<CreateEventPage> createState() => _CreateEventPageState();
}

class _CreateEventPageState extends State<CreateEventPage> {
  final _formKey = GlobalKey<FormState>();
  final eventIdController = TextEditingController();

  Training? selectedTraining;
  Trainer? selectedTrainer;
  DateTime? startDate;
  DateTime? endDate;
  final locationController = TextEditingController();

  final Set<String> selectedEmployees = {};

  late Future<List<Training>> trainingsFuture;
  late Future<List<Employee>> employeesFuture;
  late Future<List<Trainer>> trainersFuture;

  @override
  void initState() {
    super.initState();
    trainingsFuture = fetchTrainings();
    employeesFuture = fetchEmployees();
    trainersFuture = fetchTrainers();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create New Training Event')),
      body: FutureBuilder(
        future: Future.wait([trainingsFuture, trainersFuture, employeesFuture]),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final trainings = snapshot.data![0] as List<Training>;
          final trainers = snapshot.data![1] as List<Trainer>;
          final employees = snapshot.data![2] as List<Employee>;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _eventIdField(),
                  const SizedBox(height: 12),

                  _trainingDropdown(trainings),
                  const SizedBox(height: 12),

                  _trainerDropdown(trainers),
                  const SizedBox(height: 12),

                  _locationField(),
                  const SizedBox(height: 12),

                  _datePickers(),
                  const SizedBox(height: 20),

                  _employeeSelector(employees),
                  const SizedBox(height: 24),

                  _submitButton(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  // ================= EVENT ID =================
  Widget _eventIdField() {
    return TextFormField(
      controller: eventIdController,
      decoration: const InputDecoration(
        labelText: 'Event ID',
        hintText: 'EV001',
        border: OutlineInputBorder(),
      ),
      validator: (value) =>
      value == null || value.isEmpty ? 'Event ID is required' : null,
    );
  }

  // ================= TRAINING =================

  Widget _trainingDropdown(List<Training> trainings) {
    return DropdownButtonFormField<Training>(
      decoration: const InputDecoration(
        labelText: 'Select a Training Program',
        border: OutlineInputBorder(),
      ),
      items: trainings.map((t) {
        return DropdownMenuItem(
          value: t,
          child: Text(t.namaTraining),
        );
      }).toList(),
      onChanged: (value) {
        setState(() => selectedTraining = value);
      },
      validator: (value) =>
      value == null ? 'Please select a training' : null,
    );
  }

  // ================= TRAINER =================
  Widget _trainerDropdown(List<Trainer> trainers) {
    return DropdownButtonFormField<Trainer>(
      decoration: const InputDecoration(
        labelText: 'Select Trainer',
        border: OutlineInputBorder(),
      ),
      items: trainers.map((t) {
        return DropdownMenuItem(
          value: t,
          child: Text(t.namaTrainer),
        );
      }).toList(),
      onChanged: (value) {
        setState(() => selectedTrainer = value);
      },
      validator: (value) =>
      value == null ? 'Please select a trainer' : null,
    );
  }

  // ================= LOCATION =================

  Widget _locationField() {
    return TextFormField(
      controller: locationController,
      decoration: const InputDecoration(
        labelText: 'Location',
        hintText: 'Main Conference Room / Zoom',
        border: OutlineInputBorder(),
      ),
      validator: (value) =>
      value == null || value.isEmpty ? 'Location is required' : null,
    );
  }

  // ================= DATES =================

  Widget _datePickers() {
    return Row(
      children: [
        Expanded(child: _dateField('Start Date', startDate, (d) {
          setState(() => startDate = d);
        })),
        const SizedBox(width: 12),
        Expanded(child: _dateField('End Date', endDate, (d) {
          setState(() => endDate = d);
        })),
      ],
    );
  }

  Widget _dateField(
      String label,
      DateTime? value,
      Function(DateTime) onPick,
      ) {
    return InkWell(
      onTap: () async {
        final date = await showDatePicker(
          context: context,
          firstDate: DateTime(2020),
          lastDate: DateTime(2035),
          initialDate: value ?? DateTime.now(),
        );
        if (date != null) onPick(date);
      },
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        child: Text(
          value == null
              ? 'dd / mm / yyyy'
              : value.toIso8601String().substring(0, 10),
        ),
      ),
    );
  }

  // ================= EMPLOYEES =================

  Widget _employeeSelector(List<Employee> employees) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Employees Joining',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),

        ...employees.map((e) {
          return CheckboxListTile(
            title: Text(e.name),
            subtitle: Text(e.idEmployee),
            value: selectedEmployees.contains(e.idEmployee),
            onChanged: (checked) {
              setState(() {
                checked == true
                    ? selectedEmployees.add(e.idEmployee)
                    : selectedEmployees.remove(e.idEmployee);
              });
            },
          );
        }),
      ],
    );
  }

  // ================= SUBMIT =================

  Widget _submitButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        onPressed: _submit,
        child: const Text(
          'Create Training Event',
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;
    if (startDate == null || endDate == null) return;
    if (selectedEmployees.isEmpty) return;

    try {
      await createTrainingEvent(
        idEvent: eventIdController.text.trim(),
        idTraining: selectedTraining!.idTraining,
        idTrainer: selectedTrainer!.idTrainer,
        location: locationController.text,
        start: startDate!,
        end: endDate!,
        employees: selectedEmployees.toList(),
      );

      Navigator.pop(context, true);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    }
  }

}
