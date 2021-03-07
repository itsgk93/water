import 'package:flutter/material.dart';
import 'package:water/utilities/data.dart';

List<Area> _areas = Area.getAreas();
List<DropdownMenuItem<Area>> _dropdownMenuItems;
Area _selectedArea;

class AreaModule extends StatefulWidget {
  final Function areaChange;
  final String defaultArea;
  AreaModule({this.areaChange, this.defaultArea});

  @override
  _AreaModuleState createState() => _AreaModuleState();
}

class _AreaModuleState extends State<AreaModule> {
  @override
  void initState() {
    super.initState();
    _dropdownMenuItems = buildDropdownMenuItems(_areas);
    _selectedArea = widget.defaultArea != null
        ? _dropdownMenuItems
            .firstWhere((element) => element.value.name == widget.defaultArea)
            .value
        : _dropdownMenuItems[0].value;
  }

  List<DropdownMenuItem<Area>> buildDropdownMenuItems(List areas) {
    List<DropdownMenuItem<Area>> items = List();
    for (Area area in areas) {
      items.add(
        DropdownMenuItem(
          value: area,
          child: Container(
            padding: EdgeInsets.all(0),
            child: Text(
              area.name,
              style: TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500),
            ),
          ),
        ),
      );
    }
    return items;
  }

  onChangeDropdownItem(Area selectedArea) {
    setState(() {
      _selectedArea = selectedArea;
    });
    widget.areaChange(_selectedArea.name);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      child: DropdownButton(
        isExpanded: true,
        // itemHeight: 40,
        value: _selectedArea,
        items: _dropdownMenuItems,
        onChanged: onChangeDropdownItem,
      ),
    );
  }
}
