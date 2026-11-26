import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/cupertino.dart';
import 'package:money_drop/services/expense_repository.dart';
import 'package:flutter/services.dart';

import '../models/category.dart';
import '../models/transaction.dart';

class AddExpense extends StatefulWidget {
  const AddExpense({super.key, this.initial});

  final Transaction? initial;

  @override
  State<AddExpense> createState() => _AddExpenseState();
}

class _AddExpenseState extends State<AddExpense> {
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  Category? _selectedCategory;
  DateTime _selectedDateTime = DateTime.now();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final _repo = ExpenseRepository.forCurrentUser();

  bool get _isEditing => widget.initial != null;

  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final t = widget.initial;
    if (t != null) {
      _descriptionController.text = t.title;
      _amountController.text = t.amount == t.amount.roundToDouble()
          ? t.amount.toStringAsFixed(0)
          : t.amount.toString();
      _selectedCategory = t.category;
      _selectedDateTime = t.date;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.65,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Text(
                      _isEditing ? 'Edit Expense' : 'Add Expense',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Divider(color: Colors.grey[300], thickness: 1, height: 20),
                    const SizedBox(height: 20),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Description',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                        ),
                      ),
                      inputFormatters: [LengthLimitingTextInputFormatter(100)],
                      // keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter an Description';
                        }

                        return null;
                      },
                      controller: _descriptionController,
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      decoration: const InputDecoration(
                        // icon: Icon(Icons.attach_money),
                        labelText: 'Amount (฿)',
                        hintText: '0.00',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                        ),
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      inputFormatters: [
                        FilteringTextInputFormatter.allow(
                          RegExp(r'^\d*\.?\d{0,2}'),
                        ),
                      ],
                      validator: (value) {
                        final amount = double.tryParse((value ?? '').trim());
                        if (amount == null) {
                          return 'Please enter an amount';
                        }
                        if (amount <= 0) {
                          return 'Amount must be greater than 0';
                        }
                        if (amount > 10000000) {
                          return 'Amount is too large';
                        } else {
                          return null;
                        }
                      },
                      controller: _amountController,
                    ),
                    const SizedBox(height: 20),
                    ButtonTheme(
                      alignedDropdown: true,
                      child: DropdownButtonFormField<Category>(
                        isExpanded: true,
                        initialValue: _selectedCategory,
                        borderRadius: BorderRadius.circular(12.0),
                        decoration: InputDecoration(
                          labelText: 'Category',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(8.0),
                            ),
                          ),
                        ),
                        items: Category.values.map((category) {
                          return DropdownMenuItem<Category>(
                            value: category,
                            child: Text(category.title),
                          );
                        }).toList(),
                        onChanged: (Category? newValue) {
                          setState(() {
                            _selectedCategory = newValue;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Please select a category';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(height: 25),
                    InkWell(
                      onTap: _pickDateTime,
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: 'Date & Time',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(8.0),
                            ),
                          ),
                        ),
                        child: Text(
                          DateFormat('yyyy-MM-dd HH:mm')
                              .format(_selectedDateTime.toLocal()),
                          style: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    Container(
                      width: double.infinity,
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26),
                        gradient: LinearGradient(
                          colors: [
                            Theme.of(context).colorScheme.primary,
                            Theme.of(context).colorScheme.secondary,
                            Theme.of(context).colorScheme.tertiary,
                          ],
                          transform: const GradientRotation(
                            45 * 3.1415927 / 180,
                          ),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).colorScheme.secondary
                                .withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: _saving ? null : _submitExpense,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(26),
                          ),
                        ),
                        child: Text(
                          _isEditing ? 'Save' : 'Add',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDateTime() async {
    final now = DateTime.now();
    final oneYearAgo = DateTime(now.year - 1, now.month, now.day);
    final initial = _selectedDateTime.isAfter(now) ? now : _selectedDateTime;
    final minimum = initial.isBefore(oneYearAgo) ? initial : oneYearAgo;

    final dateTime = await showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Container(
            color: Theme.of(context).colorScheme.surface,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  height: 250,
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.dateAndTime,
                    initialDateTime: initial,
                    minimumDate: minimum,
                    maximumDate: now,
                    onDateTimeChanged: (DateTime newDateTime) {
                      setState(() {
                        _selectedDateTime = newDateTime;
                      });
                    },
                  ),
                ),
                CupertinoButton(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(_selectedDateTime);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );

    if (dateTime == null || !mounted) return;

    setState(() {
      _selectedDateTime = DateTime(
        dateTime.year,
        dateTime.month,
        dateTime.day,
        dateTime.hour,
        dateTime.minute,
      );
    });
  }

  void _submitExpense() {
    if (_saving) return;
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final expense = Transaction(
      id: widget.initial?.id,
      category: _selectedCategory!,
      title: _descriptionController.text.trim(),
      amount: double.parse(_amountController.text.trim()),
      date: _selectedDateTime,
    );

    final messenger = ScaffoldMessenger.of(context);
    final Future<void> request = _isEditing
        ? _repo.updateExpense(expense)
        : _repo.addExpense(expense);

    request.catchError((Object e) {
      messenger.showSnackBar(
        const SnackBar(content: Text('Could not save expense')),
      );
    });

    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _amountController.dispose();
    super.dispose();
  }
}
