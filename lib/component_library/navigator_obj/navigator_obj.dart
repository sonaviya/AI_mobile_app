import 'dart:convert';

import 'package:flutter/material.dart';

import '../local_database/local_database_helper.dart';
import '../local_database/local_database_names.dart';

class NavigatorOBJ {
  String? backRoute, currentPage;
  Map<String, dynamic>? arguments;

  NavigatorOBJ({this.currentPage, this.backRoute, this.arguments});

  Map<String, dynamic> toMap() {
    return {
      'backRoute': backRoute ?? "",
      'currentPage': currentPage ?? "",
      'arguments': arguments ?? {},
    };
  }

  factory NavigatorOBJ.fromMap(Map map) {
    return NavigatorOBJ(
      backRoute: map['backRoute'] == null ? "" : map['backRoute'] as String,
      currentPage:
          map['currentPage'] == null ? "" : map['currentPage'] as String,
      arguments: map['arguments'] == null
          ? {}
          : map['arguments'] as Map<String, dynamic>,
    );
  }

  static toListFromListMap(List m) {
    List<NavigatorOBJ> offerCategories = [];

    for (int i = 0; i < m.length; i++) {
      if (m[i] is Map) {
        offerCategories.add(NavigatorOBJ.fromMap(m[i]));
      } else {
        print("Invalid entry in the list: ${m[i]}"); // Debug print for invalid data
      }
    }

    return offerCategories;
  }



  static toListOfMapFromListMap(List<NavigatorOBJ> m) {
    List<Map> offerCategories = [];
    for (int i = 0; i < m.length; i++) {
      offerCategories.add(m[i].toMap());
    }
    return offerCategories;
  }

  Future<void> updateRouteList(NavigatorOBJ obj) async {
    List localRoutesMapList =
    await LocalDataBase().getList(DataBaseNames.localRoute, encode: false);

    // Ensure the list only contains maps
    List<NavigatorOBJ> listOfLocalRoutes =
    NavigatorOBJ.toListFromListMap(localRoutesMapList);

    listOfLocalRoutes.add(obj);

    await LocalDataBase().putList(
        DataBaseNames.localRoute, NavigatorOBJ.toListOfMapFromListMap(listOfLocalRoutes),
        encode: false);
  }



  Future<void> getRoutesLength() async {
    List localRoutesMapList =
        await LocalDataBase().getList(DataBaseNames.localRoute, encode: false);
    List<NavigatorOBJ> listOfLocalRoutes =
        NavigatorOBJ.toListFromListMap(localRoutesMapList);
    // listOfLocalRoutes.add(obj);
    //print("this is the list now${listOfLocalRoutes.length}");
    // await LocalDataBase().putList(DataBaseNames.localRoute,
    //     NavigatorOBJ.toListOfMapFromListMap(listOfLocalRoutes),encode: false);
  }

  Future<NavigatorOBJ> getThisRouteObject() async {
    List localRoutesMapList =
        await LocalDataBase().getList(DataBaseNames.localRoute, encode: false);
    List<NavigatorOBJ> listOfLocalRoutes =
        NavigatorOBJ.toListFromListMap(localRoutesMapList);
    int routeLength = listOfLocalRoutes.length;
    if (routeLength > 0) {
      return listOfLocalRoutes[listOfLocalRoutes.length - 1];
    } else {
      return NavigatorOBJ();
    }
  }

  Future<void> removeOneRoute() async {
    List localRoutesMapList =
        await LocalDataBase().getList(DataBaseNames.localRoute, encode: false);
    List<NavigatorOBJ> listOfLocalRoutes =
        NavigatorOBJ.toListFromListMap(localRoutesMapList);
    //print("current rout list ${listOfLocalRoutes.length}");
    if (listOfLocalRoutes.isNotEmpty) {
      listOfLocalRoutes.removeAt(listOfLocalRoutes.length - 1);
      await LocalDataBase().putList(DataBaseNames.localRoute,
          NavigatorOBJ.toListOfMapFromListMap(listOfLocalRoutes),
          encode: false);
    }
  }

  Future<void> clearRoute() async {
    await LocalDataBase().putList(
        DataBaseNames.localRoute, NavigatorOBJ.toListOfMapFromListMap([]),
        encode: false);
  }

  Future<void> pop(
      {required String backRoute, required BuildContext context}) async {
    await removeOneRoute();
    Navigator.pushNamedAndRemoveUntil(context, backRoute, (route) => false);
  }

  updateThisPageArgs(Map<String, dynamic> map) async {
    //print("adding args");
    try {
      List localRoutesMapList = await LocalDataBase()
          .getList(DataBaseNames.localRoute, encode: false);
      List<NavigatorOBJ> listOfLocalRoutes =
          NavigatorOBJ.toListFromListMap(localRoutesMapList);
      if (listOfLocalRoutes.isNotEmpty) {
        listOfLocalRoutes[listOfLocalRoutes.length - 1].arguments?.addAll(map);
        // //print(listOfLocalRoutes[listOfLocalRoutes.length-1].toMap());
        await LocalDataBase().putList(DataBaseNames.localRoute,
            NavigatorOBJ.toListOfMapFromListMap(listOfLocalRoutes),
            encode: false);
        //print("ninjaaa done");
      }
    } catch (e) {
      //print("ninjaaa");
      //print(e);
    }
  }
}
