

import 'package:easy_localization/easy_localization.dart';
import 'package:santoto/features/feature_directory/data/params/params_create_contact.dart';
import 'package:santoto/features/feature_directory/data/params/params_directories.dart';

import '../../../../core/utils/network_info.dart';
import '../../domain/domain.dart';

class DirectoryRepositoryImpl extends DirectoryRepositoryInterface {

  final DirectoryDatasourceInterface dataSource;
  final NetWorkInfo netWorkInfo;

  DirectoryRepositoryImpl({required this.netWorkInfo,required this.dataSource});

  @override
  Future<Map<String, dynamic>> getDirectories(ParamsDirectories params) async{
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getDirectories(params);
  }

  @override
  Future<Directory> getDetailDirectory(int idDirectory) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getDetailDirectory(idDirectory);
  }

  @override
  Future<Map<String, dynamic>> getDependencies() async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getDependencies();
  }

  @override
  Future<Contact> getDataUserContact() async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.getDataUserContact();
  }

  @override
  Future<Request> createContactUser(ParamsCrateContact params) async {
    bool hasInternet = await netWorkInfo.isConnected;
    if (!hasInternet) throw "internet_error".tr();
    return dataSource.createContactUser(params);
  }
  

}