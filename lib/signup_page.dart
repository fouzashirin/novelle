
import 'package:flutter/material.dart';
import 'otp_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {

  final _formKey = GlobalKey<FormState>();

  // Text Controllers
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  // Password visibility
  bool hidePassword = true;
  bool hideConfirmPassword = true;

  // Country
  String? selectedCountry;

  final List<String> countries = [
    'India',
    'UAE',
    'USA',
    'UK',
    'Canada',
    'Australia',
  ];

  // Gender
  String? selectedGender;

  // Date of Birth
  DateTime? selectedDate;

  // Terms and Conditions
  bool agreeTerms = false;

  // Date Picker Method
  Future<void> selectDate() async {

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  // Dispose Controllers
  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              // Heading

              const Center(
                child: Icon(
                  Icons.shopping_bag_outlined,
                  size: 55,
                  color: Colors.blue,
                ),
              ),

              const SizedBox(height: 15),

              const Center(
                child: Text(
                  'Create Account',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Center(
                child: Text(
                  'Sign up to get started with Novelle',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // FULL NAME

              const Text('Full Name'),
              const SizedBox(height: 8),

              TextFormField(
                controller: nameController,

                decoration: InputDecoration(
                  hintText: 'Enter your full name',
                  prefixIcon: const Icon(Icons.person_outline),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter your name';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 18),

              // EMAIL

              const Text('Email Address'),
              const SizedBox(height: 8),

              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,

                decoration: InputDecoration(
                  hintText: 'Enter your email',
                  prefixIcon: const Icon(Icons.email_outlined),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter email';
                  }

                  if (!RegExp(
                    r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
                  ).hasMatch(value.trim())) {
                    return 'Enter a valid email';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 18),

              // PHONE NUMBER

              const Text('Phone Number'),
              const SizedBox(height: 8),

              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,

                decoration: InputDecoration(
                  hintText: 'Enter your phone number',
                  prefixIcon: const Icon(Icons.phone_outlined),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter phone number';
                  }

                  if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
                    return 'Enter a valid 10 digit number';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 18),

              // PASSWORD

              const Text('Password'),
              const SizedBox(height: 8),

              TextFormField(
                controller: passwordController,
                obscureText: hidePassword,

                decoration: InputDecoration(
                  hintText: 'Enter your password',
                  prefixIcon: const Icon(Icons.lock_outline),

                  suffixIcon: IconButton(
                    icon: Icon(
                      hidePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),

                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter password';
                  }

                  if (value.length < 6) {
                    return 'Password must be at least 6 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 18),

              // CONFIRM PASSWORD

              const Text('Confirm Password'),
              const SizedBox(height: 8),

              TextFormField(
                controller: confirmPasswordController,
                obscureText: hideConfirmPassword,

                decoration: InputDecoration(
                  hintText: 'Confirm your password',
                  prefixIcon: const Icon(Icons.lock_outline),

                  suffixIcon: IconButton(
                    icon: Icon(
                      hideConfirmPassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),

                    onPressed: () {
                      setState(() {
                        hideConfirmPassword =
                            !hideConfirmPassword;
                      });
                    },
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please confirm password';
                  }

                  if (value != passwordController.text) {
                    return 'Passwords do not match';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // COUNTRY DROPDOWN

              const Text('Country'),
              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                initialValue: selectedCountry,

                decoration: InputDecoration(
                  hintText: 'Select your country',
                  prefixIcon: const Icon(Icons.public),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),

                items: countries.map((country) {
                  return DropdownMenuItem(
                    value: country,
                    child: Text(country),
                  );
                }).toList(),

                onChanged: (value) {
                  setState(() {
                    selectedCountry = value;
                  });
                },

                validator: (value) {
                  if (value == null) {
                    return 'Please select your country';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              // GENDER RADIO BUTTON

              const Text('Gender'),
              const SizedBox(height: 8),

              RadioGroup<String>(
                groupValue: selectedGender,

                onChanged: (value) {
                  setState(() {
                    selectedGender = value;
                  });
                },

                child: const Wrap(
                  spacing: 8,

                  children: [

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Radio<String>(value: 'Male'),
                        Text('Male'),
                      ],
                    ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Radio<String>(value: 'Female'),
                        Text('Female'),
                      ],
                    ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Radio<String>(value: 'Other'),
                        Text('Other'),
                      ],
                    ),

                  ],
                ),
              ),

              if (selectedGender == null)
                const Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: Text(
                    'Please select your gender',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              // DATE OF BIRTH

              const Text('Date of Birth'),
              const SizedBox(height: 8),

              InkWell(
                onTap: selectDate,

                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Row(
                    children: [

                      const Icon(
                        Icons.calendar_month,
                        color: Colors.grey,
                      ),

                      const SizedBox(width: 12),

                      Text(
                        selectedDate == null
                            ? 'Select your date of birth'
                            : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                        style: TextStyle(
                          color: selectedDate == null
                              ? Colors.grey
                              : Colors.black,
                        ),
                      ),

                    ],
                  ),
                ),
              ),

              if (selectedDate == null)
                const Padding(
                  padding: EdgeInsets.only(left: 12, top: 5),
                  child: Text(
                    'Please select your date of birth',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12.5,
                    ),
                  ),
                ),

              const SizedBox(height: 20),

              // TERMS AND CONDITIONS

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,

                value: agreeTerms,

                onChanged: (value) {
                  setState(() {
                    agreeTerms = value ?? false;
                  });
                },

                title: const Text(
                  'I agree to Terms & Conditions',
                  style: TextStyle(fontSize: 14),
                ),
              ),

              if (!agreeTerms)
                const Padding(
                  padding: EdgeInsets.only(left: 12),
                  child: Text(
                    'Please accept Terms & Conditions',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),

              const SizedBox(height: 25),

              // SIGNUP BUTTON

              SizedBox(
                width: double.infinity,
                height: 52,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  onPressed: () {

                    bool isValid =
                        _formKey.currentState!.validate();

                    if (selectedGender == null ||
                        selectedDate == null ||
                        !agreeTerms) {

                      setState(() {});

                    }

                    if (isValid &&
                        selectedGender != null &&
                        selectedDate != null &&
                        agreeTerms) {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OtpPage(),
                        ),
                      );

                    }

                  },

                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Center(
                child: Text(
                  'Already have an account? Login',
                  style: TextStyle(
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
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
