// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'estudiante_asignatura.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetEstudianteAsignaturaCollection on Isar {
  IsarCollection<EstudianteAsignatura> get estudianteAsignaturas =>
      this.collection();
}

const EstudianteAsignaturaSchema = CollectionSchema(
  name: r'EstudianteAsignatura',
  id: -3469197009009701343,
  properties: {
    r'asignaturaId': PropertySchema(
      id: 0,
      name: r'asignaturaId',
      type: IsarType.long,
    ),
    r'asignaturaIdIndex': PropertySchema(
      id: 1,
      name: r'asignaturaIdIndex',
      type: IsarType.long,
    ),
    r'estudianteAsignaturaIndex': PropertySchema(
      id: 2,
      name: r'estudianteAsignaturaIndex',
      type: IsarType.long,
    ),
    r'estudianteId': PropertySchema(
      id: 3,
      name: r'estudianteId',
      type: IsarType.long,
    ),
    r'estudianteIdIndex': PropertySchema(
      id: 4,
      name: r'estudianteIdIndex',
      type: IsarType.long,
    ),
    r'fechaInscripcion': PropertySchema(
      id: 5,
      name: r'fechaInscripcion',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _estudianteAsignaturaEstimateSize,
  serialize: _estudianteAsignaturaSerialize,
  deserialize: _estudianteAsignaturaDeserialize,
  deserializeProp: _estudianteAsignaturaDeserializeProp,
  idName: r'id',
  indexes: {
    r'estudianteIdIndex': IndexSchema(
      id: -1374001518729747385,
      name: r'estudianteIdIndex',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'estudianteIdIndex',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    ),
    r'asignaturaIdIndex': IndexSchema(
      id: 4099918613324419025,
      name: r'asignaturaIdIndex',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'asignaturaIdIndex',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    ),
    r'estudianteAsignaturaIndex_asignaturaId': IndexSchema(
      id: 7441806907294436407,
      name: r'estudianteAsignaturaIndex_asignaturaId',
      unique: true,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'estudianteAsignaturaIndex',
          type: IndexType.value,
          caseSensitive: false,
        ),
        IndexPropertySchema(
          name: r'asignaturaId',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _estudianteAsignaturaGetId,
  getLinks: _estudianteAsignaturaGetLinks,
  attach: _estudianteAsignaturaAttach,
  version: '3.1.0+1',
);

int _estudianteAsignaturaEstimateSize(
  EstudianteAsignatura object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _estudianteAsignaturaSerialize(
  EstudianteAsignatura object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.asignaturaId);
  writer.writeLong(offsets[1], object.asignaturaIdIndex);
  writer.writeLong(offsets[2], object.estudianteAsignaturaIndex);
  writer.writeLong(offsets[3], object.estudianteId);
  writer.writeLong(offsets[4], object.estudianteIdIndex);
  writer.writeDateTime(offsets[5], object.fechaInscripcion);
}

EstudianteAsignatura _estudianteAsignaturaDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = EstudianteAsignatura();
  object.asignaturaId = reader.readLong(offsets[0]);
  object.estudianteId = reader.readLong(offsets[3]);
  object.fechaInscripcion = reader.readDateTime(offsets[5]);
  object.id = id;
  return object;
}

P _estudianteAsignaturaDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _estudianteAsignaturaGetId(EstudianteAsignatura object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _estudianteAsignaturaGetLinks(
    EstudianteAsignatura object) {
  return [];
}

void _estudianteAsignaturaAttach(
    IsarCollection<dynamic> col, Id id, EstudianteAsignatura object) {
  object.id = id;
}

extension EstudianteAsignaturaByIndex on IsarCollection<EstudianteAsignatura> {
  Future<EstudianteAsignatura?> getByEstudianteAsignaturaIndexAsignaturaId(
      int estudianteAsignaturaIndex, int asignaturaId) {
    return getByIndex(r'estudianteAsignaturaIndex_asignaturaId',
        [estudianteAsignaturaIndex, asignaturaId]);
  }

  EstudianteAsignatura? getByEstudianteAsignaturaIndexAsignaturaIdSync(
      int estudianteAsignaturaIndex, int asignaturaId) {
    return getByIndexSync(r'estudianteAsignaturaIndex_asignaturaId',
        [estudianteAsignaturaIndex, asignaturaId]);
  }

  Future<bool> deleteByEstudianteAsignaturaIndexAsignaturaId(
      int estudianteAsignaturaIndex, int asignaturaId) {
    return deleteByIndex(r'estudianteAsignaturaIndex_asignaturaId',
        [estudianteAsignaturaIndex, asignaturaId]);
  }

  bool deleteByEstudianteAsignaturaIndexAsignaturaIdSync(
      int estudianteAsignaturaIndex, int asignaturaId) {
    return deleteByIndexSync(r'estudianteAsignaturaIndex_asignaturaId',
        [estudianteAsignaturaIndex, asignaturaId]);
  }

  Future<List<EstudianteAsignatura?>>
      getAllByEstudianteAsignaturaIndexAsignaturaId(
          List<int> estudianteAsignaturaIndexValues,
          List<int> asignaturaIdValues) {
    final len = estudianteAsignaturaIndexValues.length;
    assert(asignaturaIdValues.length == len,
        'All index values must have the same length');
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([estudianteAsignaturaIndexValues[i], asignaturaIdValues[i]]);
    }

    return getAllByIndex(r'estudianteAsignaturaIndex_asignaturaId', values);
  }

  List<EstudianteAsignatura?> getAllByEstudianteAsignaturaIndexAsignaturaIdSync(
      List<int> estudianteAsignaturaIndexValues, List<int> asignaturaIdValues) {
    final len = estudianteAsignaturaIndexValues.length;
    assert(asignaturaIdValues.length == len,
        'All index values must have the same length');
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([estudianteAsignaturaIndexValues[i], asignaturaIdValues[i]]);
    }

    return getAllByIndexSync(r'estudianteAsignaturaIndex_asignaturaId', values);
  }

  Future<int> deleteAllByEstudianteAsignaturaIndexAsignaturaId(
      List<int> estudianteAsignaturaIndexValues, List<int> asignaturaIdValues) {
    final len = estudianteAsignaturaIndexValues.length;
    assert(asignaturaIdValues.length == len,
        'All index values must have the same length');
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([estudianteAsignaturaIndexValues[i], asignaturaIdValues[i]]);
    }

    return deleteAllByIndex(r'estudianteAsignaturaIndex_asignaturaId', values);
  }

  int deleteAllByEstudianteAsignaturaIndexAsignaturaIdSync(
      List<int> estudianteAsignaturaIndexValues, List<int> asignaturaIdValues) {
    final len = estudianteAsignaturaIndexValues.length;
    assert(asignaturaIdValues.length == len,
        'All index values must have the same length');
    final values = <List<dynamic>>[];
    for (var i = 0; i < len; i++) {
      values.add([estudianteAsignaturaIndexValues[i], asignaturaIdValues[i]]);
    }

    return deleteAllByIndexSync(
        r'estudianteAsignaturaIndex_asignaturaId', values);
  }

  Future<Id> putByEstudianteAsignaturaIndexAsignaturaId(
      EstudianteAsignatura object) {
    return putByIndex(r'estudianteAsignaturaIndex_asignaturaId', object);
  }

  Id putByEstudianteAsignaturaIndexAsignaturaIdSync(EstudianteAsignatura object,
      {bool saveLinks = true}) {
    return putByIndexSync(r'estudianteAsignaturaIndex_asignaturaId', object,
        saveLinks: saveLinks);
  }

  Future<List<Id>> putAllByEstudianteAsignaturaIndexAsignaturaId(
      List<EstudianteAsignatura> objects) {
    return putAllByIndex(r'estudianteAsignaturaIndex_asignaturaId', objects);
  }

  List<Id> putAllByEstudianteAsignaturaIndexAsignaturaIdSync(
      List<EstudianteAsignatura> objects,
      {bool saveLinks = true}) {
    return putAllByIndexSync(r'estudianteAsignaturaIndex_asignaturaId', objects,
        saveLinks: saveLinks);
  }
}

extension EstudianteAsignaturaQueryWhereSort
    on QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QWhere> {
  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhere>
      anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhere>
      anyEstudianteIdIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'estudianteIdIndex'),
      );
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhere>
      anyAsignaturaIdIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'asignaturaIdIndex'),
      );
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhere>
      anyEstudianteAsignaturaIndexAsignaturaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(
            indexName: r'estudianteAsignaturaIndex_asignaturaId'),
      );
    });
  }
}

extension EstudianteAsignaturaQueryWhere
    on QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QWhereClause> {
  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteIdIndexEqualTo(int estudianteIdIndex) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'estudianteIdIndex',
        value: [estudianteIdIndex],
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteIdIndexNotEqualTo(int estudianteIdIndex) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteIdIndex',
              lower: [],
              upper: [estudianteIdIndex],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteIdIndex',
              lower: [estudianteIdIndex],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteIdIndex',
              lower: [estudianteIdIndex],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteIdIndex',
              lower: [],
              upper: [estudianteIdIndex],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteIdIndexGreaterThan(
    int estudianteIdIndex, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'estudianteIdIndex',
        lower: [estudianteIdIndex],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteIdIndexLessThan(
    int estudianteIdIndex, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'estudianteIdIndex',
        lower: [],
        upper: [estudianteIdIndex],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteIdIndexBetween(
    int lowerEstudianteIdIndex,
    int upperEstudianteIdIndex, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'estudianteIdIndex',
        lower: [lowerEstudianteIdIndex],
        includeLower: includeLower,
        upper: [upperEstudianteIdIndex],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      asignaturaIdIndexEqualTo(int asignaturaIdIndex) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'asignaturaIdIndex',
        value: [asignaturaIdIndex],
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      asignaturaIdIndexNotEqualTo(int asignaturaIdIndex) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'asignaturaIdIndex',
              lower: [],
              upper: [asignaturaIdIndex],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'asignaturaIdIndex',
              lower: [asignaturaIdIndex],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'asignaturaIdIndex',
              lower: [asignaturaIdIndex],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'asignaturaIdIndex',
              lower: [],
              upper: [asignaturaIdIndex],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      asignaturaIdIndexGreaterThan(
    int asignaturaIdIndex, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'asignaturaIdIndex',
        lower: [asignaturaIdIndex],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      asignaturaIdIndexLessThan(
    int asignaturaIdIndex, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'asignaturaIdIndex',
        lower: [],
        upper: [asignaturaIdIndex],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      asignaturaIdIndexBetween(
    int lowerAsignaturaIdIndex,
    int upperAsignaturaIdIndex, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'asignaturaIdIndex',
        lower: [lowerAsignaturaIdIndex],
        includeLower: includeLower,
        upper: [upperAsignaturaIdIndex],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexEqualToAnyAsignaturaId(
          int estudianteAsignaturaIndex) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'estudianteAsignaturaIndex_asignaturaId',
        value: [estudianteAsignaturaIndex],
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexNotEqualToAnyAsignaturaId(
          int estudianteAsignaturaIndex) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteAsignaturaIndex_asignaturaId',
              lower: [],
              upper: [estudianteAsignaturaIndex],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteAsignaturaIndex_asignaturaId',
              lower: [estudianteAsignaturaIndex],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteAsignaturaIndex_asignaturaId',
              lower: [estudianteAsignaturaIndex],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteAsignaturaIndex_asignaturaId',
              lower: [],
              upper: [estudianteAsignaturaIndex],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexGreaterThanAnyAsignaturaId(
    int estudianteAsignaturaIndex, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'estudianteAsignaturaIndex_asignaturaId',
        lower: [estudianteAsignaturaIndex],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexLessThanAnyAsignaturaId(
    int estudianteAsignaturaIndex, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'estudianteAsignaturaIndex_asignaturaId',
        lower: [],
        upper: [estudianteAsignaturaIndex],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexBetweenAnyAsignaturaId(
    int lowerEstudianteAsignaturaIndex,
    int upperEstudianteAsignaturaIndex, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'estudianteAsignaturaIndex_asignaturaId',
        lower: [lowerEstudianteAsignaturaIndex],
        includeLower: includeLower,
        upper: [upperEstudianteAsignaturaIndex],
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexAsignaturaIdEqualTo(
          int estudianteAsignaturaIndex, int asignaturaId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'estudianteAsignaturaIndex_asignaturaId',
        value: [estudianteAsignaturaIndex, asignaturaId],
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexEqualToAsignaturaIdNotEqualTo(
          int estudianteAsignaturaIndex, int asignaturaId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteAsignaturaIndex_asignaturaId',
              lower: [estudianteAsignaturaIndex],
              upper: [estudianteAsignaturaIndex, asignaturaId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteAsignaturaIndex_asignaturaId',
              lower: [estudianteAsignaturaIndex, asignaturaId],
              includeLower: false,
              upper: [estudianteAsignaturaIndex],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteAsignaturaIndex_asignaturaId',
              lower: [estudianteAsignaturaIndex, asignaturaId],
              includeLower: false,
              upper: [estudianteAsignaturaIndex],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'estudianteAsignaturaIndex_asignaturaId',
              lower: [estudianteAsignaturaIndex],
              upper: [estudianteAsignaturaIndex, asignaturaId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexEqualToAsignaturaIdGreaterThan(
    int estudianteAsignaturaIndex,
    int asignaturaId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'estudianteAsignaturaIndex_asignaturaId',
        lower: [estudianteAsignaturaIndex, asignaturaId],
        includeLower: include,
        upper: [estudianteAsignaturaIndex],
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexEqualToAsignaturaIdLessThan(
    int estudianteAsignaturaIndex,
    int asignaturaId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'estudianteAsignaturaIndex_asignaturaId',
        lower: [estudianteAsignaturaIndex],
        upper: [estudianteAsignaturaIndex, asignaturaId],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterWhereClause>
      estudianteAsignaturaIndexEqualToAsignaturaIdBetween(
    int estudianteAsignaturaIndex,
    int lowerAsignaturaId,
    int upperAsignaturaId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'estudianteAsignaturaIndex_asignaturaId',
        lower: [estudianteAsignaturaIndex, lowerAsignaturaId],
        includeLower: includeLower,
        upper: [estudianteAsignaturaIndex, upperAsignaturaId],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension EstudianteAsignaturaQueryFilter on QueryBuilder<EstudianteAsignatura,
    EstudianteAsignatura, QFilterCondition> {
  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> asignaturaIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'asignaturaId',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> asignaturaIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'asignaturaId',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> asignaturaIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'asignaturaId',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> asignaturaIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'asignaturaId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> asignaturaIdIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'asignaturaIdIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> asignaturaIdIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'asignaturaIdIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> asignaturaIdIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'asignaturaIdIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> asignaturaIdIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'asignaturaIdIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteAsignaturaIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estudianteAsignaturaIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteAsignaturaIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'estudianteAsignaturaIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteAsignaturaIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'estudianteAsignaturaIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteAsignaturaIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'estudianteAsignaturaIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estudianteId',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'estudianteId',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'estudianteId',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'estudianteId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteIdIndexEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estudianteIdIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteIdIndexGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'estudianteIdIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteIdIndexLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'estudianteIdIndex',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> estudianteIdIndexBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'estudianteIdIndex',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> fechaInscripcionEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaInscripcion',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> fechaInscripcionGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaInscripcion',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> fechaInscripcionLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaInscripcion',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> fechaInscripcionBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaInscripcion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura,
      QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension EstudianteAsignaturaQueryObject on QueryBuilder<EstudianteAsignatura,
    EstudianteAsignatura, QFilterCondition> {}

extension EstudianteAsignaturaQueryLinks on QueryBuilder<EstudianteAsignatura,
    EstudianteAsignatura, QFilterCondition> {}

extension EstudianteAsignaturaQuerySortBy
    on QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QSortBy> {
  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByAsignaturaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaId', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByAsignaturaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaId', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByAsignaturaIdIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaIdIndex', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByAsignaturaIdIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaIdIndex', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByEstudianteAsignaturaIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteAsignaturaIndex', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByEstudianteAsignaturaIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteAsignaturaIndex', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByEstudianteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteId', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByEstudianteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteId', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByEstudianteIdIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteIdIndex', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByEstudianteIdIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteIdIndex', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByFechaInscripcion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInscripcion', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      sortByFechaInscripcionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInscripcion', Sort.desc);
    });
  }
}

extension EstudianteAsignaturaQuerySortThenBy
    on QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QSortThenBy> {
  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByAsignaturaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaId', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByAsignaturaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaId', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByAsignaturaIdIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaIdIndex', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByAsignaturaIdIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaIdIndex', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByEstudianteAsignaturaIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteAsignaturaIndex', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByEstudianteAsignaturaIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteAsignaturaIndex', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByEstudianteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteId', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByEstudianteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteId', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByEstudianteIdIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteIdIndex', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByEstudianteIdIndexDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteIdIndex', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByFechaInscripcion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInscripcion', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByFechaInscripcionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInscripcion', Sort.desc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }
}

extension EstudianteAsignaturaQueryWhereDistinct
    on QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QDistinct> {
  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QDistinct>
      distinctByAsignaturaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'asignaturaId');
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QDistinct>
      distinctByAsignaturaIdIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'asignaturaIdIndex');
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QDistinct>
      distinctByEstudianteAsignaturaIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'estudianteAsignaturaIndex');
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QDistinct>
      distinctByEstudianteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'estudianteId');
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QDistinct>
      distinctByEstudianteIdIndex() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'estudianteIdIndex');
    });
  }

  QueryBuilder<EstudianteAsignatura, EstudianteAsignatura, QDistinct>
      distinctByFechaInscripcion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaInscripcion');
    });
  }
}

extension EstudianteAsignaturaQueryProperty on QueryBuilder<
    EstudianteAsignatura, EstudianteAsignatura, QQueryProperty> {
  QueryBuilder<EstudianteAsignatura, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<EstudianteAsignatura, int, QQueryOperations>
      asignaturaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'asignaturaId');
    });
  }

  QueryBuilder<EstudianteAsignatura, int, QQueryOperations>
      asignaturaIdIndexProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'asignaturaIdIndex');
    });
  }

  QueryBuilder<EstudianteAsignatura, int, QQueryOperations>
      estudianteAsignaturaIndexProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'estudianteAsignaturaIndex');
    });
  }

  QueryBuilder<EstudianteAsignatura, int, QQueryOperations>
      estudianteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'estudianteId');
    });
  }

  QueryBuilder<EstudianteAsignatura, int, QQueryOperations>
      estudianteIdIndexProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'estudianteIdIndex');
    });
  }

  QueryBuilder<EstudianteAsignatura, DateTime, QQueryOperations>
      fechaInscripcionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaInscripcion');
    });
  }
}
