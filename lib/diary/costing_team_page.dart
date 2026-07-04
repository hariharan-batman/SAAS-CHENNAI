import 'package:flutter/material.dart';

class CostingTeamPage extends StatefulWidget {
  const CostingTeamPage({Key? key}) : super(key: key);

  @override
  State<CostingTeamPage> createState() => _CostingTeamPageState();
}

class _CostingTeamPageState extends State<CostingTeamPage> {
  final _formKey = GlobalKey<FormState>();
  final _searchController = TextEditingController();
  bool _showAdvancedFilter = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Costing Team', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue[700],
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Form Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Costing Details',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildDropdownField('Quote Status', ['Pending', 'Sent', 'Revised', 'Approved']),
                        _buildTextField('Quote Sent'),
                        _buildTextField('Revised Quote'),
                        _buildTextField('Purchase Order'),
                        _buildTextField('Invoice No'),
                        _buildTextField('Delivery Challan'),
                        _buildTextField('E Way Bill'),
                        _buildDropdownField('Payment Method', ['Cash', 'Credit', 'Bank Transfer', 'Cheque']),
                        _buildTextField('Advance Payment', keyboardType: TextInputType.number),
                        _buildTextField('Outstanding Amount', keyboardType: TextInputType.number),
                        _buildTextField('Vendor Rate', keyboardType: TextInputType.number),
                        _buildTextField('Customer Price', keyboardType: TextInputType.number),
                        _buildDropdownField('Second Chance', ['Yes', 'No']),
                        _buildDropdownField('Approved / Rejected', ['Approved', 'Rejected', 'Pending']),
                        _buildTextField('Profit', keyboardType: TextInputType.number),
                        const SizedBox(height: 20),
                        // Action Buttons
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.save),
                                label: const Text('Save'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue[700],
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.edit),
                                label: const Text('Edit'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.blue[700],
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(Icons.arrow_back),
                                label: const Text('Back'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.grey[700],
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                                icon: const Icon(Icons.home),
                                label: const Text('Home'),
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: Colors.grey[700],
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Search Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: 'Search...',
                          prefixIcon: const Icon(Icons.search),
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: () {
                          setState(() {
                            _showAdvancedFilter = !_showAdvancedFilter;
                          });
                        },
                        icon: const Icon(Icons.filter_list),
                        label: const Text('Advanced Filter'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.blue[700],
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Data Table
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    headingRowColor: MaterialStateProperty.all(Colors.blue[50]),
                    columns: const [
                      DataColumn(label: Text('Select', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Quote Status', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Quote Sent', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Revised Quote', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Purchase Order', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Invoice No', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Delivery Challan', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('E Way Bill', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Payment Method', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Advance Payment', style: TextStyle(fontWeight: FontWeight.bold))),
                    ],
                    rows: List.generate(
                      5,
                      (index) => DataRow(
                        cells: [
                          DataCell(Checkbox(value: false, onChanged: (val) {})),
                          DataCell(Text('Sent')),
                          DataCell(Text('2024-0${index + 1}-15')),
                          DataCell(Text('Rev-${index + 1}')),
                          DataCell(Text('PO-${index + 1}00${index + 1}')),
                          DataCell(Text('INV-${index + 1}00${index + 1}')),
                          DataCell(Text('DC-${index + 1}00${index + 1}')),
                          DataCell(Text('EWB-${index + 1}00${index + 1}')),
                          DataCell(Text('Credit')),
                          DataCell(Text('₹ ${(index + 1) * 10000}')),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String label, {int maxLines = 1, TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        maxLines: maxLines,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.blue[700]!),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField(String label, List<String> items) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey[300]!),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.blue[700]!),
          ),
        ),
        items: items.map((String value) {
          return DropdownMenuItem<String>(
            value: value,
            child: Text(value),
          );
        }).toList(),
        onChanged: (String? newValue) {},
      ),
    );
  }
}
