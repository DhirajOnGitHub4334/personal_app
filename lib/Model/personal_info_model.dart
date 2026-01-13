// To parse this JSON data, do
//
//     final PersonalInfoModel = PersonalInfoModelFromJson(jsonString);

import 'dart:convert';

PersonalInfoModel personalInfoModelFromJson(String str) =>
    PersonalInfoModel.fromJson(json.decode(str));

String personalInfoModelToJson(PersonalInfoModel data) =>
    json.encode(data.toJson());

class PersonalInfoModel {
  String? name;
  String? designation;
  String? technology;
  MediaChannel? mediaChannel;
  String? description;
  String? personalQuote;
  List<String>? skills;
  List<Experience>? experience;
  List<Education>? education;

  PersonalInfoModel({
    this.name,
    this.designation,
    this.technology,
    this.mediaChannel,
    this.description,
    this.personalQuote,
    this.skills,
    this.experience,
    this.education,
  });

  factory PersonalInfoModel.fromJson(Map<String, dynamic> json) =>
      PersonalInfoModel(
        name: json["name"]?.toString() ?? '',
        designation: json["designation"]?.toString() ?? '',
        technology: json["technology"]?.toString() ?? '',
        mediaChannel: MediaChannel.fromJson(json["mediaChannel"]),
        description: json["description"]?.toString() ?? '',
        personalQuote: json["personalQuote"]?.toString() ?? '',
        skills: json["skills"] == null
            ? []
            : List<String>.from(json["skills"].map((x) => x)),
        experience: json["experience"] == null
            ? []
            : List<Experience>.from(
                json["experience"].map((x) => Experience.fromJson(x))),
        education: json["education"] == null
            ? []
            : List<Education>.from(
                json["education"].map((x) => Education.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "designation": designation,
        "technology": technology,
        "mediaChannel": mediaChannel!.toJson(),
        "description": description,
        "personalQuote": personalQuote,
        "skills": List<dynamic>.from(skills!.map((x) => x)),
        "experience": List<dynamic>.from(experience!.map((x) => x.toJson())),
        "education": List<dynamic>.from(education!.map((x) => x.toJson())),
      };
}

class Education {
  String? degree;
  String? university;
  String? specialization;
  String? institute;

  Education({
    this.degree,
    this.university,
    this.specialization,
    this.institute,
  });

  factory Education.fromJson(Map<String, dynamic> json) => Education(
        degree: json["degree"]?.toString() ?? '',
        university: json["university"]?.toString() ?? '',
        specialization: json["specialization"]?.toString() ?? '',
        institute: json["institute"]?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        "degree": degree,
        "university": university,
        "specialization": specialization,
        "institute": institute,
      };
}

class Experience {
  String? company;
  String? role;
  String? duration;
  List<String>? responsibilities;

  Experience({
    this.company,
    this.role,
    this.duration,
    this.responsibilities,
  });

  factory Experience.fromJson(Map<String, dynamic> json) => Experience(
        company: json["company"]?.toString() ?? '',
        role: json["role"]?.toString() ?? '',
        duration: json["duration"]?.toString() ?? '',
        responsibilities: json["responsibilities"] == null
            ? []
            : List<String>.from(json["responsibilities"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "company": company,
        "role": role,
        "duration": duration,
        "responsibilities": List<dynamic>.from(responsibilities!.map((x) => x)),
      };
}

class MediaChannel {
  String? linkedin;
  String? email;
  String? mobileNo;

  MediaChannel({
    this.linkedin,
    this.email,
    this.mobileNo,
  });

  factory MediaChannel.fromJson(Map<String, dynamic> json) => MediaChannel(
        linkedin: json["linkedin"]?.toString() ?? '',
        email: json["email"]?.toString() ?? '',
        mobileNo: json["mobileNo"]?.toString() ?? '',
      );

  Map<String, dynamic> toJson() => {
        "linkedin": linkedin,
        "email": email,
        "mobileNo": mobileNo,
      };
}
