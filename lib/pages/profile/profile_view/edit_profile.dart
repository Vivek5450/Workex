import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/user_prefrences_controller.dart';
import 'package:workex_jobs_flutter/utils/colors/colors.dart';



class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  final UserPreferencesController userPreferences =
  Get.find<UserPreferencesController>();

  /// ✅ Normalize the role string
  String resolveRole(String rawRole) {
    final role = rawRole.toUpperCase();
    if (role.contains('STAFF')) return 'STAFF';
    if (role.contains('EMPLOYER')) return 'EMPLOYER';
    if (role.contains('EMPLOYEE')) return 'EMPLOYEE';
    return role;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back),
          color: kWhiteColor,
        ),
        backgroundColor: kBlueColor,
        title: const Text(
          'Edit Profile',
          style: TextStyle(color: kWhiteColor, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () {
              userPreferences.editProfileData();
            },
            child: const Text(
              'Save',
              style: TextStyle(
                  fontSize: 18,
                  color: kWhiteColor,
                  fontWeight: FontWeight.bold),
            ),
          )
        ],
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: userPreferences.getRemoteConfigEditProfileData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final profileConfig = snapshot.data ?? {};
          final resolvedRole = resolveRole(userPreferences.userRole.value);
          final currentRoleConfig = profileConfig[resolvedRole];

          if (currentRoleConfig == null ||
              currentRoleConfig is! Map<String, dynamic>) {
            return const Center(
                child: Text('Profile config not found for your role.'));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                    child: _circleAvatar(
                        currentRoleConfig['isPicEditable'] ?? false)),
                _textBox("Name", userPreferences.nameController,
                    userPreferences.userName.value,
                    isEditable: currentRoleConfig['isNameEditable'] ?? false),
                _textBoxMobile(
                    "Mobile Number",
                    userPreferences.mobileController,
                    userPreferences.userMobileNumber.value),
                _textBox("Email", userPreferences.emailController,
                    userPreferences.userEmailId.value,
                    isEditable: currentRoleConfig['isEmailEditable'] ?? false),
                _textBox("Designation", userPreferences.designationController,
                    userPreferences.userDesignation.value,
                    isEditable:
                    currentRoleConfig['isDesignationEditable'] ?? false),
                _textBox("Gender", userPreferences.genderController,
                    userPreferences.userGender.value,
                    isEditable: currentRoleConfig['isGenderEditable'] ?? false),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _circleAvatar(bool isEditable) {
    return Obx(() => Stack(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundImage: userPreferences.userProfilePic.value.isNotEmpty
              ? NetworkImage(userPreferences.userProfilePic.value)
              : null,
        ),
        if (isEditable)
          Positioned(
            bottom: 1,
            right: 5,
            child: GestureDetector(
              onTap: () {
                // Handle profile image edit
              },
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kGreyColor2,
                ),
                child: const Icon(Icons.edit, color: kBlueColor, size: 20),
              ),
            ),
          ),
      ],
    ));
  }

  Widget _textBoxMobile(
      String label, TextEditingController controller, String value) {
    if (controller.text.isEmpty) {
      controller.text = value;
    }
    return TextFormField(
      keyboardType: TextInputType.phone,
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontSize: 18),
      ),
      enabled: false, // Always non-editable
    );
  }

  Widget _textBox(String label, TextEditingController controller, String value,
      {bool isEditable = true}) {
    if (controller.text.isEmpty) {
      controller.text = value;
    }
    return TextFormField(
      controller: controller,
      enabled: isEditable,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(fontSize: 18),
      ),
    );
  }
}
