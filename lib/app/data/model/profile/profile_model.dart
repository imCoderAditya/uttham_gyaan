// To parse this JSON data, do
//
//     final profileModel = profileModelFromJson(jsonString);

import 'dart:convert';

ProfileModel profileModelFromJson(String str) => ProfileModel.fromJson(json.decode(str));

String profileModelToJson(ProfileModel data) => json.encode(data.toJson());

class ProfileModel {
    final int? statusCode;
    final String? message;
    final ProfileData? data;

    ProfileModel({
        this.statusCode,
        this.message,
        this.data,
    });

    ProfileModel copyWith({
        int? statusCode,
        String? message,
        ProfileData? data,
    }) => 
        ProfileModel(
            statusCode: statusCode ?? this.statusCode,
            message: message ?? this.message,
            data: data ?? this.data,
        );

    factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        statusCode: json["StatusCode"],
        message: json["Message"],
        data: json["Data"] == null ? null : ProfileData.fromJson(json["Data"]),
    );

    Map<String, dynamic> toJson() => {
        "StatusCode": statusCode,
        "Message": message,
        "Data": data?.toJson(),
    };
}

class ProfileData {
    final int? userId;
    final String? imagepath;
    final String? fullName;
    final String? email;
    final String? phone;
    final bool? isVerified;
    final BankDetails? bankDetails;
    final double? walletBalance;
    final int? totalAffiliates;
    final int? convertedCount;
    final double? totalCommission;

    ProfileData({
        this.userId,
        this.imagepath,
        this.fullName,
        this.email,
        this.phone,
        this.isVerified,
        this.bankDetails,
        this.walletBalance,
        this.totalAffiliates,
        this.convertedCount,
        this.totalCommission,
    });

    ProfileData copyWith({
        int? userId,
        String? imagepath,
        String? fullName,
        String? email,
        String? phone,
        bool? isVerified,
        BankDetails? bankDetails,
        double? walletBalance,
        int? totalAffiliates,
        int? convertedCount,
        double? totalCommission,
    }) => 
        ProfileData(
            userId: userId ?? this.userId,
            imagepath: imagepath ?? this.imagepath,
            fullName: fullName ?? this.fullName,
            email: email ?? this.email,
            phone: phone ?? this.phone,
            isVerified: isVerified ?? this.isVerified,
            bankDetails: bankDetails ?? this.bankDetails,
            walletBalance: walletBalance ?? this.walletBalance,
            totalAffiliates: totalAffiliates ?? this.totalAffiliates,
            convertedCount: convertedCount ?? this.convertedCount,
            totalCommission: totalCommission ?? this.totalCommission,
        );

    factory ProfileData.fromJson(Map<String, dynamic> json) => ProfileData(
        userId: json["UserID"],
        imagepath: json["imagepath"],
        fullName: json["FullName"],
        email: json["Email"],
        phone: json["Phone"],
        isVerified: json["IsVerified"],
        bankDetails: json["BankDetails"] == null ? null : BankDetails.fromJson(json["BankDetails"]),
        walletBalance: json["WalletBalance"],
        totalAffiliates: json["TotalAffiliates"],
        convertedCount: json["ConvertedCount"],
        totalCommission: json["TotalCommission"],
    );

    Map<String, dynamic> toJson() => {
        "UserID": userId,
        "imagepath": imagepath,
        "FullName": fullName,
        "Email": email,
        "Phone": phone,
        "IsVerified": isVerified,
        "BankDetails": bankDetails?.toJson(),
        "WalletBalance": walletBalance,
        "TotalAffiliates": totalAffiliates,
        "ConvertedCount": convertedCount,
        "TotalCommission": totalCommission,
    };
}

class BankDetails {
    final int? bankDetailId;
    final String? accountHolderName;
    final String? accountNumber;
    final String? ifscCode;
    final String? upiId;
    final String? bankName;
    final String? phonePe;
    final String? googlePay;
    final DateTime? createdDate;
    final DateTime? updatedDate;

    BankDetails({
        this.bankDetailId,
        this.accountHolderName,
        this.accountNumber,
        this.ifscCode,
        this.upiId,
        this.bankName,
        this.phonePe,
        this.googlePay,
        this.createdDate,
        this.updatedDate,
    });

    BankDetails copyWith({
        int? bankDetailId,
        String? accountHolderName,
        String? accountNumber,
        String? ifscCode,
        String? upiId,
        String? bankName,
        String? phonePe,
        String? googlePay,
        DateTime? createdDate,
        DateTime? updatedDate,
    }) => 
        BankDetails(
            bankDetailId: bankDetailId ?? this.bankDetailId,
            accountHolderName: accountHolderName ?? this.accountHolderName,
            accountNumber: accountNumber ?? this.accountNumber,
            ifscCode: ifscCode ?? this.ifscCode,
            upiId: upiId ?? this.upiId,
            bankName: bankName ?? this.bankName,
            phonePe: phonePe ?? this.phonePe,
            googlePay: googlePay ?? this.googlePay,
            createdDate: createdDate ?? this.createdDate,
            updatedDate: updatedDate ?? this.updatedDate,
        );

    factory BankDetails.fromJson(Map<String, dynamic> json) => BankDetails(
        bankDetailId: json["BankDetailID"],
        accountHolderName: json["AccountHolderName"],
        accountNumber: json["AccountNumber"],
        ifscCode: json["IFSCCode"],
        upiId: json["UPIId"],
        bankName: json["BankName"],
        phonePe: json["PhonePe"],
        googlePay: json["GooglePay"],
        createdDate: json["CreatedDate"] == null ? null : DateTime.parse(json["CreatedDate"]),
        updatedDate: json["UpdatedDate"] == null ? null : DateTime.parse(json["UpdatedDate"]),
    );

    Map<String, dynamic> toJson() => {
        "BankDetailID": bankDetailId,
        "AccountHolderName": accountHolderName,
        "AccountNumber": accountNumber,
        "IFSCCode": ifscCode,
        "UPIId": upiId,
        "BankName": bankName,
        "PhonePe": phonePe,
        "GooglePay": googlePay,
        "CreatedDate": createdDate?.toIso8601String(),
        "UpdatedDate": updatedDate?.toIso8601String(),
    };
}
