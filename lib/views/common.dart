import 'package:flutter/material.dart';

const biru = Color(0xFF2E75B6);
const biruMuda = Color(0xFFDCEBFA);
const hariList = ['Senin', 'Selasa', 'Rabu', 'Kamis', 'Jumat'];
const warnaMapel = [Colors.red, Colors.purple, Colors.green, Colors.orange, Colors.amber, Colors.blue, Colors.brown];

InputDecoration inputDeco() => InputDecoration(
    isDense: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)));

Widget tombol(String t, VoidCallback onTap, {Color color = biru}) => SizedBox(
    width: double.infinity,
    height: 46,
    child: ElevatedButton(
        style: ElevatedButton.styleFrom(
            backgroundColor: color, foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
        onPressed: onTap, child: Text(t, style: const TextStyle(fontSize: 16))));
