class DelegateAuthModel {
  final String localCoreId;
  final DelegateName delegateName;
  final String delegatedSignature;

  DelegateAuthModel(
      {required this.localCoreId,
      required this.delegateName,
      required this.delegatedSignature});

  // generate to json
  Map<String, dynamic> toJson() => {
        "localCoreId": localCoreId,
        "delegateName": delegateName.name,
        "delegatedSignature": delegatedSignature
      };

  // generate from json
  factory DelegateAuthModel.fromJSON(Map<String, dynamic> json) =>
      DelegateAuthModel(
          localCoreId: json["localCoreId"],
          delegateName: DelegateName.values.firstWhere(
              (element) => element.name == json["delegateName"]),
          delegatedSignature: json["delegatedSignature"]);
}

// All possible names of delegates
enum DelegateName { heyo }


