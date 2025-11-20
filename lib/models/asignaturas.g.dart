// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'asignaturas.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetAsignaturasCollection on Isar {
  IsarCollection<Asignaturas> get asignaturas => this.collection();
}

const AsignaturasSchema = CollectionSchema(
  name: r'Asignaturas',
  id: -8496516745686264483,
  properties: {
    r'nombre': PropertySchema(
      id: 0,
      name: r'nombre',
      type: IsarType.string,
    ),
    r'profesorId': PropertySchema(
      id: 1,
      name: r'profesorId',
      type: IsarType.long,
    )
  },
  estimateSize: _asignaturasEstimateSize,
  serialize: _asignaturasSerialize,
  deserialize: _asignaturasDeserialize,
  deserializeProp: _asignaturasDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _asignaturasGetId,
  getLinks: _asignaturasGetLinks,
  attach: _asignaturasAttach,
  version: '3.1.0+1',
);

int _asignaturasEstimateSize(
  Asignaturas object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.nombre.length * 3;
  return bytesCount;
}

void _asignaturasSerialize(
  Asignaturas object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.nombre);
  writer.writeLong(offsets[1], object.profesorId);
}

Asignaturas _asignaturasDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Asignaturas();
  object.id = id;
  object.nombre = reader.readString(offsets[0]);
  object.profesorId = reader.readLong(offsets[1]);
  return object;
}

P _asignaturasDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _asignaturasGetId(Asignaturas object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _asignaturasGetLinks(Asignaturas object) {
  return [];
}

void _asignaturasAttach(
    IsarCollection<dynamic> col, Id id, Asignaturas object) {
  object.id = id;
}

extension AsignaturasQueryWhereSort
    on QueryBuilder<Asignaturas, Asignaturas, QWhere> {
  QueryBuilder<Asignaturas, Asignaturas, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension AsignaturasQueryWhere
    on QueryBuilder<Asignaturas, Asignaturas, QWhereClause> {
  QueryBuilder<Asignaturas, Asignaturas, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterWhereClause> idNotEqualTo(
      Id id) {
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

  QueryBuilder<Asignaturas, Asignaturas, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterWhereClause> idBetween(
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
}

extension AsignaturasQueryFilter
    on QueryBuilder<Asignaturas, Asignaturas, QFilterCondition> {
  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> idBetween(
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

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> nombreEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition>
      nombreGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> nombreLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> nombreBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nombre',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition>
      nombreStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> nombreEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> nombreContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'nombre',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition> nombreMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'nombre',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition>
      nombreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nombre',
        value: '',
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition>
      nombreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'nombre',
        value: '',
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition>
      profesorIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'profesorId',
        value: value,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition>
      profesorIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'profesorId',
        value: value,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition>
      profesorIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'profesorId',
        value: value,
      ));
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterFilterCondition>
      profesorIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'profesorId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension AsignaturasQueryObject
    on QueryBuilder<Asignaturas, Asignaturas, QFilterCondition> {}

extension AsignaturasQueryLinks
    on QueryBuilder<Asignaturas, Asignaturas, QFilterCondition> {}

extension AsignaturasQuerySortBy
    on QueryBuilder<Asignaturas, Asignaturas, QSortBy> {
  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> sortByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> sortByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> sortByProfesorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'profesorId', Sort.asc);
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> sortByProfesorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'profesorId', Sort.desc);
    });
  }
}

extension AsignaturasQuerySortThenBy
    on QueryBuilder<Asignaturas, Asignaturas, QSortThenBy> {
  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> thenByNombre() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.asc);
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> thenByNombreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nombre', Sort.desc);
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> thenByProfesorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'profesorId', Sort.asc);
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QAfterSortBy> thenByProfesorIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'profesorId', Sort.desc);
    });
  }
}

extension AsignaturasQueryWhereDistinct
    on QueryBuilder<Asignaturas, Asignaturas, QDistinct> {
  QueryBuilder<Asignaturas, Asignaturas, QDistinct> distinctByNombre(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nombre', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Asignaturas, Asignaturas, QDistinct> distinctByProfesorId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'profesorId');
    });
  }
}

extension AsignaturasQueryProperty
    on QueryBuilder<Asignaturas, Asignaturas, QQueryProperty> {
  QueryBuilder<Asignaturas, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Asignaturas, String, QQueryOperations> nombreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nombre');
    });
  }

  QueryBuilder<Asignaturas, int, QQueryOperations> profesorIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'profesorId');
    });
  }
}
