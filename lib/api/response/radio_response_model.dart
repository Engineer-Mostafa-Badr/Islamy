class RadioResponseModel {
  List<Radios>? radios;

  RadioResponseModel({this.radios});

  RadioResponseModel.fromJson(Map<String, dynamic> json) {
    if (json["radios"] is List) {
      radios = json["radios"] == null
          ? null
          : (json["radios"] as List).map((e) => Radios.fromJson(e)).toList();
    }
  }

  static List<RadioResponseModel> fromList(List<Map<String, dynamic>> list) {
    return list.map(RadioResponseModel.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (radios != null) {
      data["radios"] = radios?.map((e) => e.toJson()).toList();
    }
    return data;
  }
}

class Radios {
  int? id;
  String? name;
  String? url;
  String? recentDate;

  Radios({this.id, this.name, this.url, this.recentDate});

  Radios.fromJson(Map<String, dynamic> json) {
    if (json["id"] is int) {
      id = json["id"];
    }
    if (json["name"] is String) {
      name = json["name"];
    }
    if (json["url"] is String) {
      url = json["url"];
    }
    if (json["recent_date"] is String) {
      recentDate = json["recent_date"];
    }
  }

  static List<Radios> fromList(List<Map<String, dynamic>> list) {
    return list.map(Radios.fromJson).toList();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data["id"] = id;
    data["name"] = name;
    data["url"] = url;
    data["recent_date"] = recentDate;
    return data;
  }
}
