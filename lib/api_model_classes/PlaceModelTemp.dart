// To parse this JSON data, do
//
//     final placeModelTemp = placeModelTempFromJson(jsonString);

import 'dart:convert';

PlaceModelTemp placeModelTempFromJson(String str) => PlaceModelTemp.fromJson(json.decode(str));

String placeModelTempToJson(PlaceModelTemp data) => json.encode(data.toJson());

class PlaceModelTemp {
  List<dynamic>? htmlAttributions;
  String? nextPageToken;
  List<Result>? results;
  String? status;

  PlaceModelTemp({
    this.htmlAttributions,
    this.nextPageToken,
    this.results,
    this.status,
  });

  factory PlaceModelTemp.fromJson(Map<String, dynamic> json) => PlaceModelTemp(
    htmlAttributions: json["html_attributions"] == null
        ? []
        : List<dynamic>.from(json["html_attributions"]?.map((x) => x) ?? []),
    nextPageToken: json["next_page_token"] ?? '',
    results: json["results"] is List
        ? List<Result>.from(json["results"].map((x) => Result.fromJson(x)))
        : [], // Ensures you only map over if it's actually a list
    status: json["status"] ?? '',
  );
  Map<String, dynamic> toJson() => {
    "html_attributions": htmlAttributions == null ? [] : List<dynamic>.from(htmlAttributions!.map((x) => x)),
    "next_page_token": nextPageToken,
    "results": results == null ? [] : List<dynamic>.from(results!.map((x) => x.toJson())),
    "status": status,
  };
}

class Result {
  BusinessStatus? businessStatus;
  String? formattedAddress;
  Geometry? geometry;
  String? icon;
  IconBackgroundColor? iconBackgroundColor;
  String? iconMaskBaseUri;
  String? name;
  OpeningHours? openingHours;
  List<Photo>? photos;
  String? placeId;
  PlusCode? plusCode;
  double? rating;
  String? reference;
  List<Type>? types;
  int? userRatingsTotal;

  Result({
    this.businessStatus,
    this.formattedAddress,
    this.geometry,
    this.icon,
    this.iconBackgroundColor,
    this.iconMaskBaseUri,
    this.name,
    this.openingHours,
    this.photos,
    this.placeId,
    this.plusCode,
    this.rating,
    this.reference,
    this.types,
    this.userRatingsTotal,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
    businessStatus: businessStatusValues.map[json["business_status"]]!,
    formattedAddress: json["formatted_address"],
    geometry: json["geometry"] == null ? null : Geometry.fromJson(json["geometry"]),
    icon: json["icon"],
    iconBackgroundColor: iconBackgroundColorValues.map[json["icon_background_color"]] ?? IconBackgroundColor.THE_7_B9_EB0,
    iconMaskBaseUri: json["icon_mask_base_uri"],
    name: json["name"],
    openingHours: json["opening_hours"] == null ? null : OpeningHours.fromJson(json["opening_hours"]),
    photos: json["photos"] == null ? [] : List<Photo>.from(json["photos"]!.map((x) => Photo.fromJson(x))),
    placeId: json["place_id"],
    plusCode: json["plus_code"] == null ? null : PlusCode.fromJson(json["plus_code"]),
    rating: json["rating"]?.toDouble(),
    reference: json["reference"],
    types: json["types"] == null
        ? []
        : List<Type>.from(json["types"].map((x) => typeValues.map[x] ?? Type.ESTABLISHMENT)),
    userRatingsTotal: json["user_ratings_total"] ?? 0,
  );

  Map<String, dynamic> toJson() => {
    "business_status": businessStatusValues.reverse[businessStatus],
    "formatted_address": formattedAddress,
    "geometry": geometry?.toJson(),
    "icon": icon,
    "icon_background_color": iconBackgroundColorValues.reverse[iconBackgroundColor],
    "icon_mask_base_uri": iconMaskBaseUri,
    "name": name,
    "opening_hours": openingHours?.toJson(),
    "photos": photos == null ? [] : List<dynamic>.from(photos!.map((x) => x.toJson())),
    "place_id": placeId,
    "plus_code": plusCode?.toJson(),
    "rating": rating,
    "reference": reference,
    "types": types == null ? [] : List<dynamic>.from(types!.map((x) => typeValues.reverse[x])),
    "user_ratings_total": userRatingsTotal,
  };
}

enum BusinessStatus {
  OPERATIONAL
}

final businessStatusValues = EnumValues({
  "OPERATIONAL": BusinessStatus.OPERATIONAL
});

class Geometry {
  Location? location;
  Viewport? viewport;

  Geometry({
    this.location,
    this.viewport,
  });

  factory Geometry.fromJson(Map<String, dynamic> json) => Geometry(
    location: json["location"] == null ? null : Location.fromJson(json["location"]),
    viewport: json["viewport"] == null ? null : Viewport.fromJson(json["viewport"]),
  );

  Map<String, dynamic> toJson() => {
    "location": location?.toJson(),
    "viewport": viewport?.toJson(),
  };
}

class Location {
  double? lat;
  double? lng;

  Location({
    this.lat,
    this.lng,
  });

  factory Location.fromJson(Map<String, dynamic> json) => Location(
    lat: json["lat"]?.toDouble(),
    lng: json["lng"]?.toDouble(),
  );

  Map<String, dynamic> toJson() => {
    "lat": lat,
    "lng": lng,
  };
}

class Viewport {
  Location? northeast;
  Location? southwest;

  Viewport({
    this.northeast,
    this.southwest,
  });

  factory Viewport.fromJson(Map<String, dynamic> json) => Viewport(
    northeast: json["northeast"] == null ? null : Location.fromJson(json["northeast"]),
    southwest: json["southwest"] == null ? null : Location.fromJson(json["southwest"]),
  );

  Map<String, dynamic> toJson() => {
    "northeast": northeast?.toJson(),
    "southwest": southwest?.toJson(),
  };
}

enum IconBackgroundColor {
  THE_7_B9_EB0
}

final iconBackgroundColorValues = EnumValues({
  "#7B9EB0": IconBackgroundColor.THE_7_B9_EB0
});

class OpeningHours {
  bool? openNow;

  OpeningHours({
    this.openNow,
  });

  factory OpeningHours.fromJson(Map<String, dynamic> json) => OpeningHours(
    openNow: json["open_now"],
  );

  Map<String, dynamic> toJson() => {
    "open_now": openNow,
  };
}

class Photo {
  int? height;
  List<String>? htmlAttributions;
  String? photoReference;
  int? width;

  Photo({
    this.height,
    this.htmlAttributions,
    this.photoReference,
    this.width,
  });

  factory Photo.fromJson(Map<String, dynamic> json) => Photo(
    height: json["height"],
    htmlAttributions: json["html_attributions"] == null ? [] : List<String>.from(json["html_attributions"]!.map((x) => x)),
    photoReference: json["photo_reference"],
    width: json["width"],
  );

  Map<String, dynamic> toJson() => {
    "height": height,
    "html_attributions": htmlAttributions == null ? [] : List<dynamic>.from(htmlAttributions!.map((x) => x)),
    "photo_reference": photoReference,
    "width": width,
  };
}

class PlusCode {
  String? compoundCode;
  String? globalCode;

  PlusCode({
    this.compoundCode,
    this.globalCode,
  });

  factory PlusCode.fromJson(Map<String, dynamic> json) => PlusCode(
    compoundCode: json["compound_code"],
    globalCode: json["global_code"],
  );

  Map<String, dynamic> toJson() => {
    "compound_code": compoundCode,
    "global_code": globalCode,
  };
}

enum Type {
  ESTABLISHMENT,
  POINT_OF_INTEREST,
  PRIMARY_SCHOOL,
  SCHOOL,
  SECONDARY_SCHOOL,
  UNIVERSITY
}

final typeValues = EnumValues({
  "establishment": Type.ESTABLISHMENT,
  "point_of_interest": Type.POINT_OF_INTEREST,
  "primary_school": Type.PRIMARY_SCHOOL,
  "school": Type.SCHOOL,
  "secondary_school": Type.SECONDARY_SCHOOL,
  "university": Type.UNIVERSITY
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
