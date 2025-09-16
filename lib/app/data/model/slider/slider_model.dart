// To parse this JSON data, do
//
//     final sliderModel = sliderModelFromJson(jsonString);

import 'dart:convert';

List<SliderModel> sliderModelFromJson(String str) => List<SliderModel>.from(json.decode(str).map((x) => SliderModel.fromJson(x)));

String sliderModelToJson(List<SliderModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class SliderModel {
    final int? sliderId;
    final String? imageUrl;
    final int? orderNo;
    final DateTime? createdAt;

    SliderModel({
        this.sliderId,
        this.imageUrl,
        this.orderNo,
        this.createdAt,
    });

    SliderModel copyWith({
        int? sliderId,
        String? imageUrl,
        int? orderNo,
        DateTime? createdAt,
    }) => 
        SliderModel(
            sliderId: sliderId ?? this.sliderId,
            imageUrl: imageUrl ?? this.imageUrl,
            orderNo: orderNo ?? this.orderNo,
            createdAt: createdAt ?? this.createdAt,
        );

    factory SliderModel.fromJson(Map<String, dynamic> json) => SliderModel(
        sliderId: json["SliderID"],
        imageUrl: json["ImageUrl"],
        orderNo: json["OrderNo"],
        createdAt: json["CreatedAt"] == null ? null : DateTime.parse(json["CreatedAt"]),
    );

    Map<String, dynamic> toJson() => {
        "SliderID": sliderId,
        "ImageUrl": imageUrl,
        "OrderNo": orderNo,
        "CreatedAt": createdAt?.toIso8601String(),
    };
}
