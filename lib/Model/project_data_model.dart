// To parse this JSON data, do
//
//     final ProjectDataModel = ProjectDataModelFromJson(jsonString);

import 'dart:convert';

ProjectDataModel projectDataModelFromJson(String str) =>
    ProjectDataModel.fromJson(json.decode(str));

String projectDataModelToJson(ProjectDataModel data) =>
    json.encode(data.toJson());

class ProjectDataModel {
  List<ProjectDatum>? projectData;

  ProjectDataModel({
    this.projectData,
  });

  factory ProjectDataModel.fromJson(Map<String, dynamic> json) =>
      ProjectDataModel(
        projectData: (json["project_data"] == null)
            ? []
            : List<ProjectDatum>.from(
                json["project_data"].map((x) => ProjectDatum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "project_data": List<dynamic>.from(projectData!.map((x) => x.toJson())),
      };
}

class ProjectDatum {
  String? projectName;
  List<String>? description;

  ProjectDatum({
    this.projectName,
    this.description,
  });

  factory ProjectDatum.fromJson(Map<String, dynamic> json) => ProjectDatum(
        projectName: json["project_name"]?.toString() ?? "",
        description: (json["description"] == null)
            ? []
            : List<String>.from(json["description"].map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "project_name": projectName,
        "description": List<dynamic>.from(description!.map((x) => x)),
      };
}
