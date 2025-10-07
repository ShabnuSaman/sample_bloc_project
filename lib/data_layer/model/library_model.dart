class LibraryDTO {
  int? id;
  String? accessionNo;
  dynamic rackNo;
  dynamic rowNo;
  dynamic reason;
  String? activeStatus;
  String? reserveStatus;
  String? penaltyStatus;
  String? referenceStatus;
  dynamic bookMaster;
  MasterId? masterId;
  dynamic idEnc;

  LibraryDTO(
      {this.id,
        this.accessionNo,
        this.rackNo,
        this.rowNo,
        this.reason,
        this.activeStatus,
        this.reserveStatus,
        this.penaltyStatus,
        this.referenceStatus,
        this.bookMaster,
        this.masterId,
        this.idEnc});

  LibraryDTO.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    accessionNo = json['accessionNo'];
    rackNo = json['rackNo'];
    rowNo = json['rowNo'];
    reason = json['reason'];
    activeStatus = json['activeStatus'];
    reserveStatus = json['reserveStatus'];
    penaltyStatus = json['penaltyStatus'];
    referenceStatus = json['referenceStatus'];
    bookMaster = json['bookMaster'];
    masterId = json['masterId'] != null
        ? new MasterId.fromJson(json['masterId'])
        : null;
    idEnc = json['idEnc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['accessionNo'] = accessionNo;
    data['rackNo'] = rackNo;
    data['rowNo'] = rowNo;
    data['reason'] = reason;
    data['activeStatus'] = activeStatus;
    data['reserveStatus'] = reserveStatus;
    data['penaltyStatus'] = penaltyStatus;
    data['referenceStatus'] = referenceStatus;
    data['bookMaster'] = bookMaster;
    if (masterId != null) {
      data['masterId'] = masterId!.toJson();
    }
    data['idEnc'] = idEnc;
    return data;
  }
}

class MasterId {
  int? id;
  int? count;
  String? bookName;
  String? authorName;
  String? publisherName;
  BookType? bookType;
  Language? language;
  double? price;
  int? noOfPages;

  MasterId(
      {this.id,
        this.count,
        this.bookName,
        this.authorName,
        this.publisherName,
        this.bookType,
        this.language,
        this.price,
        this.noOfPages});

  MasterId.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    count = json['count'];
    bookName = json['bookName'];
    authorName = json['authorName'];
    publisherName = json['publisherName'];
    bookType = json['bookType'] != null
        ? new BookType.fromJson(json['bookType'])
        : null;
    language = json['language'] != null
        ? new Language.fromJson(json['language'])
        : null;
    price = json['price'];
    noOfPages = json['noOfPages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['count'] = count;
    data['bookName'] = bookName;
    data['authorName'] = authorName;
    data['publisherName'] = publisherName;
    if (bookType != null) {
      data['bookType'] = bookType!.toJson();
    }
    if (language != null) {
      data['language'] = language!.toJson();
    }
    data['price'] = price;
    data['noOfPages'] = noOfPages;
    return data;
  }
}

class BookType {
  int? id;
  String? bookType;
  String? rackNumber;
  String? activeStatus;

  BookType({this.id, this.bookType, this.rackNumber, this.activeStatus});

  BookType.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    bookType = json['bookType'];
    rackNumber = json['rackNumber'];
    activeStatus = json['activeStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['bookType'] = bookType;
    data['rackNumber'] = rackNumber;
    data['activeStatus'] = activeStatus;
    return data;
  }
}

class Language {
  int? id;
  String? language;
  String? activeStatus;

  Language({this.id, this.language, this.activeStatus});

  Language.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    language = json['language'];
    activeStatus = json['activeStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['language'] = language;
    data['activeStatus'] = activeStatus;
    return data;
  }
}
