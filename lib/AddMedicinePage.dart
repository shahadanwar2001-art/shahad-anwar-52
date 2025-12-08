import 'package:flutter/material.dart';
class AddMedicinePage extends StatefulWidget {
  const AddMedicinePage({super.key});

  @override
  State<AddMedicinePage> createState() => _AddMedicinePageState();
}

class _AddMedicinePageState extends State<AddMedicinePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _dosageController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  String? _selectedFrequency = '1';
  TimeOfDay? _selectedTime;

  // دالة لاختيار الوقت باستخدام TimePicker
  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }


  void _addMedicine() {
    if (_formKey.currentState!.validate()) {
      final medicineData = {
        'الاسم': _nameController.text,
        'الجرعة': _dosageController.text,
        'التكرار': _selectedFrequency,
        'الوقت': _selectedTime?.format(context),
        'الملاحظات': _notesController.text,
      };


      // عرض رسالة نجاح للمستخدم
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('تمت إضافة الدواء: ${_nameController.text} بنجاح!', textAlign: TextAlign.right),
          backgroundColor: Colors.black,
          duration: const Duration(seconds: 2),
        ),
      );


      Navigator.of(context).pop();
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFE6E5E4),
        appBar: AppBar(
          title: Text('إضافة دواء جديد'),
          backgroundColor: Color(0xFFE6E5E4),
          foregroundColor: Colors.black,
          centerTitle: true,
        ),
        body: SingleChildScrollView(
            padding: EdgeInsets.all(16.0),
            child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children:[
                  TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'اسم الدواء',labelStyle:TextStyle(color: Colors.black,fontSize: 20),
                    prefixIcon: Icon(Icons.healing),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال اسم الدواء';
                    }
                    return null;
                  },
                  textAlign: TextAlign.right,
                ),
                const SizedBox(height: 20),

                TextFormField(
                    controller: _dosageController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'الجرعة (مثال: 5 ملغ / قرص واحد)',labelStyle:TextStyle(color: Colors.black,fontSize: 20),
                      prefixIcon: Icon(Icons.add_task),
                      border: OutlineInputBorder(),),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'الرجاء إدخال الجرعة';
                    }
                    return null;
                  },
                  textAlign: TextAlign.right,
                ),
                    const SizedBox(height: 20),

                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black),
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                      child: DropdownButtonFormField<String>(
                        decoration: const InputDecoration(
                          labelText: 'تكرار الدواء',labelStyle:TextStyle(color: Colors.black,fontSize: 24),
                          prefixIcon: Icon(Icons.repeat),
                          border: InputBorder.none, // إزالة الحدود المكررة
                          contentPadding: EdgeInsets.zero,
                        ),
                        value: _selectedFrequency,
                        items: <String>['1', '2', '3']
                            .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text('$value مرات في اليوم',style:TextStyle(color: Colors.black,
                                fontSize: 18), textAlign: TextAlign.right),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _selectedFrequency = newValue;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 20),

                    ListTile(
                      title: Text(
                        _selectedTime == null
                            ? 'اختر وقت بدء الجرعة'
                            : 'وقت بدء الجرعة: ${_selectedTime!.format(context)}',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                          fontSize: 24,
                          color: _selectedTime == null ? Colors.grey[800] : Colors.black,
                        ),
                      ),
                      leading: const Icon(Icons.access_time),
                      trailing: const Icon(Icons.edit, color: Color(0xFF536878)),
                      onTap: () => _selectTime(context),
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(color: Colors.grey),
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                    const SizedBox(height: 20),

                    TextFormField(
                      controller: _notesController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'ملاحظات (اختياري)',labelStyle:TextStyle(color: Colors.black,fontSize: 20),
                        hintText: 'مثال: يؤخذ بعد الأكل، أو لا يؤخذ مع الحليب',hintStyle: TextStyle(color: Colors.black,fontSize: 16),
                        prefixIcon: Icon(Icons.note_add),
                        border: OutlineInputBorder(),
                        alignLabelWithHint: true,
                      ),
                      textAlign: TextAlign.right,
                    ),
                    const SizedBox(height: 30),

                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pushNamed('/indexpage');},
                        icon: const Icon(Icons.save, color: Colors.white),
                        label: const Text(
                        'إضافة الدواء',
                        style: TextStyle(fontSize: 24, color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF536878),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        ),
                        ),
                    ),
                  ],
                ),
            ),
        ),
    );
  }
}