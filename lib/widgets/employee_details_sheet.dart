import 'package:flutter/material.dart';
import 'package:flutter3_g3/model/employee.dart';
import 'package:flutter3_g3/utils/string_extension.dart';

class EmployeeDetailsSheet extends StatelessWidget {
  const EmployeeDetailsSheet({super.key, required this.employee});

  final Employee employee;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(clipBehavior: Clip.none,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1549789161-bc6be9c8ba51?q=80&w=687&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D',
                  ),
                ),
              ),
              height: 100,
              width: double.infinity,
              alignment: Alignment.center,
              child: Text(
                employee.name,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Positioned(
              bottom: -30,
              left: 30,
              child: CircleAvatar(
                radius: 40,
                backgroundColor: Colors.green[100],
                backgroundImage: employee.image != null
                    ? NetworkImage(employee.image!)
                    : null,
                child: employee.image == null
                    ? Text(
                        employee.name.firstLetters(),
                        style: TextStyle(color: Colors.white),
                      )
                    : null,
              ),
            ),
          ],
        ),
        SizedBox(height: 30),
        ListTile(
          title: Text(employee.position),
          subtitle: Text(employee.department),
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.email, color: Colors.red),
          title: Text(employee.email ?? 'No email provided'),
        ),
        ListTile(
          leading: Icon(Icons.call, color: Colors.green),
          title: Text(employee.phoneNumber ?? 'No phone number provided'),
        ),
        ListTile(
          leading: Icon(Icons.location_on, color: Colors.blue),
          title: Text(employee.address ?? 'No address provided'),
        ),
      ],
    );
  }
}
