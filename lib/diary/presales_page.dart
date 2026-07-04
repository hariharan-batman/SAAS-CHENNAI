import 'package:flutter/material.dart';

class PresalesPage extends StatefulWidget {
  const PresalesPage({Key? key}) : super(key: key);

  @override
  State<PresalesPage> createState() => _PresalesPageState();
}

class _PresalesPageState extends State<PresalesPage> {
  final _formKey = GlobalKey<FormState>();
  final _searchController = TextEditingController();
  bool _showAdvancedFilter = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text('Presales', style: TextStyle(fontWeight: FontWeight.bold)),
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
                          'Quote Status',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[800],
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildTextField('Customer Name'),
                        _buildTextField('Company Name'),
                        _buildTextField('Address', maxLines: 2),
                        _buildTextField('Location'),
                        _buildTextField('Pin Code', keyboardType: TextInputType.number),
                        _buildTextField('Email ID', keyboardType: TextInputType.emailAddress),
                        _buildTextField('Mobile No', keyboardType: TextInputType.phone),
                        _buildTextField('Office No', keyboardType: TextInputType.phone),
                        _buildTextField('Character'),
                        _buildTextField('Customer Feedback', maxLines: 3),
                        _buildTextField('Follow Up'),
                        _buildDropdownField('Quote Status', ['Pending', 'Sent', 'Revised', 'Approved']),
                        _buildTextField('Quote Sent'),
                        _buildTextField('Revised Quotes'),
                        _buildTextField('Purchase Order'),
                        _buildTextField('Invoice No'),
                        _buildTextField('Delivery Challan'),
                        _buildTextField('E-Way Bill'),
                        _buildDropdownField('Payment Status', ['Pending', 'Partial', 'Complete']),
                        _buildTextField('Product Details', maxLines: 3),
                        _buildTextField('HSN Code'),
                        _buildTextField('Reference'),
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
                      if (_showAdvancedFilter) ...[
                        const SizedBox(height: 12),
                        _buildTextField('Company Name'),
                        _buildTextField('Email'),
                        _buildTextField('Location'),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text('Apply Filter'),
                        ),
                      ],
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
                      DataColumn(label: Text('Company', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Email', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Name', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Address', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Location', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Pin Code', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Mobile No', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Office No', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Character', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Feedback', style: TextStyle(fontWeight: FontWeight.bold))),
                    ],
                    rows: List.generate(
                      5,
                      (index) => DataRow(
                        cells: [
                          DataCell(Checkbox(value: false, onChanged: (val) {})),
                          DataCell(Text('Company ${index + 1}')),
                          DataCell(Text('email${index + 1}@example.com')),
                          DataCell(Text('Name ${index + 1}')),
                          DataCell(Text('Address ${index + 1}')),
                          DataCell(Text('Location ${index + 1}')),
                          DataCell(Text('60000${index + 1}')),
                          DataCell(Text('+91 98765${index}210')),
                          DataCell(Text('044-${index}567890')),
                          DataCell(Text('Character ${index + 1}')),
                          DataCell(Text('Feedback ${index + 1}')),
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
