import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:santoto/features/feature_directory/directory.dart';

class DetailDirectoryPage extends StatefulWidget {
  const DetailDirectoryPage({super.key});

  @override
  State<DetailDirectoryPage> createState() => _DetailDirectoryPageState();
}

class _DetailDirectoryPageState extends State<DetailDirectoryPage> {

  late DirectoryProvider directoryProvider;

  @override
  Widget build(BuildContext context) {
    directoryProvider = Provider.of<DirectoryProvider>(context);
    return const Placeholder();
  }
}
