import 'package:evently_test/ui/model/event_dm.dart';
import 'package:evently_test/ui/utils/app_colors.dart';
import 'package:evently_test/ui/utils/app_styles.dart';
import 'package:flutter/material.dart';

class CategoriesTabBar extends StatefulWidget {
  final List<CategoryDM> categories;
  final Function(CategoryDM) onChanged;

  const CategoriesTabBar({super.key,
    required this.categories,required this.onChanged});

  @override
  State<CategoriesTabBar> createState() => _CategoriesTabBarState();
}

class _CategoriesTabBarState extends State<CategoriesTabBar> {
  var selectedIndex=0;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: widget.categories.length,
        child: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: Colors.transparent,
            dividerColor: Colors.transparent,
            onTap: (index){
              selectedIndex=index;
              widget.onChanged(widget.categories[index]);
              setState(() {});
            },
            tabs: widget.categories.map(mapCategoryToWidget).toList()));

  }

  Widget mapCategoryToWidget(CategoryDM category){
    bool isSelected=selectedIndex==widget.categories.indexOf(category);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16,vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: isSelected?AppColors.blue:AppColors.white,


      ),
      child: Row(
        children: [
          Icon(category.icon,color: isSelected?AppColors.white:AppColors.blue,),
          SizedBox(width: 8,),
          Text(category.name,style: isSelected? AppStyles.white18Medium:AppStyles.blue18Medium,),
        ],
      ),
    );
  }
}
