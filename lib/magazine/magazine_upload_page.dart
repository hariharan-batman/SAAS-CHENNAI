import 'package:flutter/material.dart';
import 'dart:io';

class MagazineUploadPage extends StatefulWidget {
  const MagazineUploadPage({super.key});

  @override
  State<MagazineUploadPage> createState() => _MagazineUploadPageState();
}

class _MagazineUploadPageState extends State<MagazineUploadPage> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  
  String? _selectedCategory;
  File? _selectedPDF;
  File? _selectedCover;
  bool _isUploading = false;

  final List<String> categories = [
    'News',
    'Business',
    'Technology',
    'Entertainment',
    'Sports',
    'Lifestyle',
    'Travel',
    'Education',
    'Health',
    'Science',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _authorController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Upload Magazine',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.help_outline, color: Colors.black87),
            onPressed: () {
              _showUploadGuide();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildUploadHeader(),
            const SizedBox(height: 32),
            _buildUploadForm(),
          ],
        ),
      ),
    );
  }

  Widget _buildUploadHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0066FF), Color(0xFF0052CC)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.cloud_upload, size: 48, color: Colors.white),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Share Your Content',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Upload magazines, articles, or stories to share with the community',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Magazine Title
          _buildTextField(
            controller: _titleController,
            label: 'Magazine Title',
            hint: 'Enter magazine title',
            icon: Icons.title,
          ),
          const SizedBox(height: 20),
          
          // Author Name
          _buildTextField(
            controller: _authorController,
            label: 'Author Name',
            hint: 'Enter your name',
            icon: Icons.person,
          ),
          const SizedBox(height: 20),
          
          // Category Dropdown
          _buildCategoryDropdown(),
          const SizedBox(height: 20),
          
          // Description
          _buildTextField(
            controller: _descriptionController,
            label: 'Description',
            hint: 'Brief description of your magazine',
            icon: Icons.description,
            maxLines: 4,
          ),
          const SizedBox(height: 24),
          
          // Upload PDF Section
          _buildUploadSection(
            title: 'Upload PDF',
            description: 'Select your magazine PDF file',
            icon: Icons.picture_as_pdf,
            file: _selectedPDF,
            onTap: _selectPDF,
          ),
          const SizedBox(height: 20),
          
          // Upload Cover Section
          _buildUploadSection(
            title: 'Upload Cover Image',
            description: 'Select cover image (JPG, PNG)',
            icon: Icons.image,
            file: _selectedCover,
            onTap: _selectCoverImage,
          ),
          const SizedBox(height: 32),
          
          // Action Buttons
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: const Color(0xFF0066FF)),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Text(
              ' *',
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFF5F5F5),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.category, size: 18, color: Color(0xFF0066FF)),
            SizedBox(width: 8),
            Text(
              'Category',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              ' *',
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedCategory,
              isExpanded: true,
              hint: const Text('Select a category'),
              items: categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value;
                });
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUploadSection({
    required String title,
    required String description,
    required IconData icon,
    required File? file,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: const Color(0xFF0066FF)),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Text(
              ' *',
              style: TextStyle(color: Colors.red),
            ),
          ],
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: onTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: file != null ? const Color(0xFF0066FF) : Colors.grey[300]!,
                width: 2,
                style: BorderStyle.solid,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  file != null ? Icons.check_circle : icon,
                  size: 48,
                  color: file != null ? const Color(0xFF0066FF) : Colors.grey[400],
                ),
                const SizedBox(height: 12),
                Text(
                  file != null ? 'File selected' : description,
                  style: TextStyle(
                    fontSize: 14,
                    color: file != null ? const Color(0xFF0066FF) : Colors.grey[600],
                    fontWeight: file != null ? FontWeight.w600 : FontWeight.normal,
                  ),
                ),
                if (file != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    file.path.split('/').last,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _saveDraft,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              side: const BorderSide(color: Color(0xFF0066FF)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.save_outlined, size: 20),
                SizedBox(width: 8),
                Text(
                  'Save Draft',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _isUploading ? null : _uploadMagazine,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0066FF),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: _isUploading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.cloud_upload, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Upload',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  void _selectPDF() {
    // Implementation for PDF file selection
    // In production, use file_picker package
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('PDF file picker would open here'),
        duration: Duration(seconds: 1),
      ),
    );
    // Simulate file selection
    setState(() {
      _selectedPDF = File('sample_magazine.pdf');
    });
  }

  void _selectCoverImage() {
    // Implementation for image file selection
    // In production, use image_picker package
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Image picker would open here'),
        duration: Duration(seconds: 1),
      ),
    );
    // Simulate file selection
    setState(() {
      _selectedCover = File('cover_image.jpg');
    });
  }

  void _saveDraft() {
    if (_titleController.text.isEmpty) {
      _showError('Please enter a title to save draft');
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Draft saved successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _uploadMagazine() {
    // Validate form
    if (_titleController.text.isEmpty) {
      _showError('Please enter magazine title');
      return;
    }
    if (_authorController.text.isEmpty) {
      _showError('Please enter author name');
      return;
    }
    if (_selectedCategory == null) {
      _showError('Please select a category');
      return;
    }
    if (_descriptionController.text.isEmpty) {
      _showError('Please enter a description');
      return;
    }
    if (_selectedPDF == null) {
      _showError('Please upload a PDF file');
      return;
    }
    if (_selectedCover == null) {
      _showError('Please upload a cover image');
      return;
    }

    // Start upload
    setState(() {
      _isUploading = true;
    });

    // Simulate upload process
    Future.delayed(const Duration(seconds: 3), () {
      setState(() {
        _isUploading = false;
      });

      // Show success dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Row(
            children: const [
              Icon(Icons.check_circle, color: Colors.green, size: 28),
              SizedBox(width: 12),
              Text('Upload Successful!'),
            ],
          ),
          content: const Text(
            'Your magazine has been uploaded successfully and is now under review.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context); // Go back to previous page
              },
              child: const Text('OK'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _resetForm();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0066FF),
              ),
              child: const Text('Upload Another'),
            ),
          ],
        ),
      );
    });
  }

  void _resetForm() {
    setState(() {
      _titleController.clear();
      _authorController.clear();
      _descriptionController.clear();
      _selectedCategory = null;
      _selectedPDF = null;
      _selectedCover = null;
    });
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showUploadGuide() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Upload Guidelines'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text(
                'File Requirements:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('• PDF: Maximum 50MB'),
              Text('• Cover: JPG/PNG, Maximum 5MB'),
              Text('• Recommended cover size: 1200x1600px'),
              SizedBox(height: 16),
              Text(
                'Content Guidelines:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('• Ensure you have rights to upload'),
              Text('• No copyrighted material without permission'),
              Text('• Content must follow community guidelines'),
              Text('• Review will take 1-2 business days'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}
