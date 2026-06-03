import 'package:flutter/material.dart';
import '../models/photo_model.dart';
import '../models/project_model.dart';
import '../models/visit_model.dart';

class DummyData {
  DummyData._();

  static const ProjectModel project = ProjectModel(
    name: 'Sharma Residence - 3BHK Interior',
    projectId: 'ST-PAT-2024-0125',
    siteAddress: 'Boring Road, Patna, Bihar - 800001',
    status: 'In Progress',
  );

  static const VisitModel visit = VisitModel(
    visitDate: '20 May 2024',
    capturedBy: 'Amit Verma',
    workStage: 'Installation',
    areaRoom: 'Kitchen',
    notes: 'Kitchen base units installation is 80% completed.',
    weather: 'Clear, 32°C',
    siteCondition: 'Good',
  );

  static const List<PhotoModel> photos = [
    PhotoModel(label: 'During Work', time: '20 May 2024, 10:15 AM', title: 'Kitchen base unit progress',     capturedBy: 'Amit Verma', placeholderColor: Color(0xFFD4B896)),
    PhotoModel(label: 'During Work', time: '20 May 2024, 10:18 AM', title: 'Tall unit shutter installation',  capturedBy: 'Amit Verma', placeholderColor: Color(0xFFB8A080)),
    PhotoModel(label: 'During Work', time: '20 May 2024, 11:05 AM', title: 'Wall cabinet installation',       capturedBy: 'Amit Verma', placeholderColor: Color(0xFFC4A87A)),
    PhotoModel(label: 'During Work', time: '20 May 2024, 11:20 AM', title: 'Countertop fitting',              capturedBy: 'Amit Verma', placeholderColor: Color(0xFFB0C4C8)),
    PhotoModel(label: 'During Work', time: '20 May 2024, 12:30 PM', title: 'Overall site progress',           capturedBy: 'Amit Verma', placeholderColor: Color(0xFFBEB8A0)),
    PhotoModel(label: 'During Work', time: '20 May 2024, 01:10 PM', title: 'Electrical work in progress',     capturedBy: 'Amit Verma', placeholderColor: Color(0xFFD0B8A8)),
  ];

  static const List<String> mediaTabs  = ['Photos (24)', 'Videos (6)', '360° View (2)', 'All Files (32)'];
  static const List<String> filterTabs = ['All (24)', 'Before Work (4)', 'During Work (16)', 'After Work (4)'];
}