import 'package:flutter/material.dart';
import 'package:flutter3_g3/enums/snack_bar_type.dart';
import 'package:flutter3_g3/model/constants.dart';
import 'package:flutter3_g3/model/employee.dart';
import 'package:flutter3_g3/ui_model/ui_constants.dart';
import 'package:flutter3_g3/utils/context_extension.dart';
import 'package:flutter3_g3/utils/string_extension.dart';
import 'package:flutter3_g3/widgets/employee_details_sheet.dart';
import 'package:url_launcher/url_launcher.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[300],
          indent: 30,
          endIndent: 30,
          thickness: 1,
        ),
        itemCount: employees.length,
        itemBuilder: (context, index) => ListTile(
          onTap: () => context.showSnackbar(
            employees[index].name,
            actionLabel: 'Show Details',
            onActionPressed: () {
              showEmployeeDetails(context, employees[index]);
            },
          ),
          title: Text(employees[index].name),
          subtitle: Text(
            '${employees[index].position} at ${employees[index].department}',
          ),
          leading: CircleAvatar(
            radius: 32,
            backgroundColor: Colors.green[100],
            backgroundImage: employees[index].image != null
                ? NetworkImage(employees[index].image!)
                : null,
            child: employees[index].image == null
                ? Text(
                    employees[index].name.firstLetters(),
                    style: TextStyle(color: Colors.white),
                  )
                : null,
          ),
          trailing: SizedBox(
            width: 100,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: employees[index].phoneNumber != null
                      ? () => _callEmployee(
                          context,
                          employees[index].phoneNumber!,
                        )
                      : null,
                  child: Icon(
                    Icons.call,
                    color: employees[index].phoneNumber != null
                        ? Colors.green
                        : Colors.grey,
                  ),
                ),
                SizedBox(width: 5),
                InkWell(
                  onTap: employees[index].email != null
                      ? () => _sendEmail(context, employees[index].email)
                      : null,
                  child: Icon(
                    Icons.email,
                    color: employees[index].email != null
                        ? Colors.red
                        : Colors.grey,
                  ),
                ),
                SizedBox(width: 5),
                Icon(Icons.location_on, color: Colors.blue),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showEmployeeDetails(BuildContext context, Employee employee) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (context) => EmployeeDetailsSheet(employee: employee),
    );
  }

  Future<void> _callEmployee(BuildContext context, String phoneNumber) async {
    try {
      Uri url = Uri.parse('tel:$phoneNumber');
      bool b = await canLaunchUrl(url);
      if (b) {
        await launchUrl(url);
      }
    } catch (e) {
      context.showSnackbar(
        'Could not launch phone app',
        type: SnackBarType.error,
      );
    }
  }

  Future<void> _sendEmail(BuildContext context, String? email) async {
    try {
      Uri url = Uri.parse('mailto:$email');
      bool b = await canLaunchUrl(url);
      if (b) {
        await launchUrl(url);
      }
    } catch (e) {
      context.showSnackbar(
        'Could not launch email app',
        type: SnackBarType.error,
      );
    }
  }
}
/*
schema
---------
tel
mailto
sms
http
https
geo

 */
