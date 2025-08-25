import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:provider/provider.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';
import 'package:santoto/config/config.dart';
import 'package:santoto/core/core.dart';
import 'package:santoto/features/feature_news/new.dart';
import 'package:share_plus/share_plus.dart';


class DetailNewPage extends StatefulWidget {
  static const String routeName = 'detail_new_page';
  final New notice;
  const DetailNewPage({super.key, required this.notice});

  @override
  State<DetailNewPage> createState() => _DetailNewPageState();
}

class _DetailNewPageState extends State<DetailNewPage> {

  late NewsProvider newsProvider;
  final _refreshController = RefreshController(initialRefresh: false);

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_){
      newsProvider.newDetail = null;
      newsProvider.getNewDetail(
          idNew: widget.notice.id,
          showError: (error)=>Utils().showSnackBar(context, message: error,fromError: true)
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    newsProvider = Provider.of<NewsProvider>(context);
    return Scaffold(
      backgroundColor:AppColors.backGround,
      body: SafeArea(top: false, child: _body()),
    );
  }

  Widget _body(){
    return Stack(
      children: [
        Column(
          children: [
            HeaderSimpleBack(title: "!${"not_lose".tr()},",
              subTitle: "${"none_new".tr()}!",
              nameModule: "info_tomasino".tr(),
              trailingWidget: newsProvider.newDetail?.url != "" ? IconButton(onPressed: _shareNotice,
                  icon: Icon(
                    Ionicons.share_social,
                    size: 30,
                    color: Colors.white,
                  )):null,
            ),
            const SizedBox(height: 5),
            Expanded(child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      newsProvider.newDetail?.subject??'',
                      textAlign: TextAlign.center,
                      style: TextStyles.poppins(size: 20,color: AppColors.bluePrimary,fontWeight: AppFonts.semiBold),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Image.network(
                    newsProvider.newDetail?.image??"",
                    width: double.infinity,
                    fit: BoxFit.cover,
                    height: 272,
                    errorBuilder: (_,__,___)=>PlaceHolderImage( width: double.infinity, height: 272),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 32),
                    child: Text(
                      Utils().upperFirstCase(newsProvider.newDetail?.text??""),
                      style: TextStyles.poppins(size: 15,color: AppColors.bluePrimary),
                    ),
                  ),
                  const SizedBox(height: 120)
                ],
              ),
            ))
          ],
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: ItemInfoNew(notice: newsProvider.newDetail),
        ),
        Visibility(
            visible: newsProvider.isLoading,
            child: LoadingProgress())
      ],
    );
  }

  _shareNotice(){
    SharePlus.instance.share(
        ShareParams(uri: Uri.parse(newsProvider.newDetail?.url??""))
    );
  }
}
