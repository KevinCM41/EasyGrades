// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notas.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetNotasCollection on Isar {
  IsarCollection<Notas> get notas => this.collection();
}

const NotasSchema = CollectionSchema(
  name: r'Notas',
  id: -3710829498142382319,
  properties: {
    r'actividadId': PropertySchema(
      id: 0,
      name: r'actividadId',
      type: IsarType.long,
    ),
    r'asignaturaId': PropertySchema(
      id: 1,
      name: r'asignaturaId',
      type: IsarType.long,
    ),
    r'comentarios': PropertySchema(
      id: 2,
      name: r'comentarios',
      type: IsarType.string,
    ),
    r'estudianteId': PropertySchema(
      id: 3,
      name: r'estudianteId',
      type: IsarType.long,
    ),
    r'fechaCalificacion': PropertySchema(
      id: 4,
      name: r'fechaCalificacion',
      type: IsarType.dateTime,
    ),
    r'nota': PropertySchema(
      id: 5,
      name: r'nota',
      type: IsarType.double,
    )
  },
  estimateSize: _notasEstimateSize,
  serialize: _notasSerialize,
  deserialize: _notasDeserialize,
  deserializeProp: _notasDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _notasGetId,
  getLinks: _notasGetLinks,
  attach: _notasAttach,
  version: '3.1.0+1',
);

int _notasEstimateSize(
  Notas object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.comentarios;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _notasSerialize(
  Notas object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.actividadId);
  writer.writeLong(offsets[1], object.asignaturaId);
  writer.writeString(offsets[2], object.comentarios);
  writer.writeLong(offsets[3], object.estudianteId);
  writer.writeDateTime(offsets[4], object.fechaCalificacion);
  writer.writeDouble(offsets[5], object.nota);
}

Notas _notasDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = Notas();
  object.actividadId = reader.readLong(offsets[0]);
  object.asignaturaId = reader.readLong(offsets[1]);
  object.comentarios = reader.readStringOrNull(offsets[2]);
  object.estudianteId = reader.readLong(offsets[3]);
  object.fechaCalificacion = reader.readDateTimeOrNull(offsets[4]);
  object.id = id;
  object.nota = reader.readDouble(offsets[5]);
  return object;
}

P _notasDeserializeProp<P>(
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
      return (reader.readStringOrNull(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _notasGetId(Notas object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _notasGetLinks(Notas object) {
  return [];
}

void _notasAttach(IsarCollection<dynamic> col, Id id, Notas object) {
  object.id = id;
}

extension NotasQueryWhereSort on QueryBuilder<Notas, Notas, QWhere> {
  QueryBuilder<Notas, Notas, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension NotasQueryWhere on QueryBuilder<Notas, Notas, QWhereClause> {
  QueryBuilder<Notas, Notas, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<Notas, Notas, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<Notas, Notas, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<Notas, Notas, QAfterWhereClause> idBetween(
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

extension NotasQueryFilter on QueryBuilder<Notas, Notas, QFilterCondition> {
  QueryBuilder<Notas, Notas, QAfterFilterCondition> actividadIdEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'actividadId',
        value: value,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> actividadIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'actividadId',
        value: value,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> actividadIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'actividadId',
        value: value,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> actividadIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'actividadId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> asignaturaIdEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'asignaturaId',
        value: value,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> asignaturaIdGreaterThan(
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

  QueryBuilder<Notas, Notas, QAfterFilterCondition> asignaturaIdLessThan(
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

  QueryBuilder<Notas, Notas, QAfterFilterCondition> asignaturaIdBetween(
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

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'comentarios',
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'comentarios',
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'comentarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'comentarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'comentarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'comentarios',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'comentarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'comentarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'comentarios',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'comentarios',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'comentarios',
        value: '',
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> comentariosIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'comentarios',
        value: '',
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> estudianteIdEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estudianteId',
        value: value,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> estudianteIdGreaterThan(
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

  QueryBuilder<Notas, Notas, QAfterFilterCondition> estudianteIdLessThan(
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

  QueryBuilder<Notas, Notas, QAfterFilterCondition> estudianteIdBetween(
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

  QueryBuilder<Notas, Notas, QAfterFilterCondition> fechaCalificacionIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'fechaCalificacion',
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition>
      fechaCalificacionIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'fechaCalificacion',
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> fechaCalificacionEqualTo(
      DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaCalificacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition>
      fechaCalificacionGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaCalificacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> fechaCalificacionLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaCalificacion',
        value: value,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> fechaCalificacionBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaCalificacion',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<Notas, Notas, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<Notas, Notas, QAfterFilterCondition> idBetween(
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

  QueryBuilder<Notas, Notas, QAfterFilterCondition> notaEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'nota',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> notaGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'nota',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> notaLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'nota',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<Notas, Notas, QAfterFilterCondition> notaBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'nota',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension NotasQueryObject on QueryBuilder<Notas, Notas, QFilterCondition> {}

extension NotasQueryLinks on QueryBuilder<Notas, Notas, QFilterCondition> {}

extension NotasQuerySortBy on QueryBuilder<Notas, Notas, QSortBy> {
  QueryBuilder<Notas, Notas, QAfterSortBy> sortByActividadId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actividadId', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByActividadIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actividadId', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByAsignaturaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaId', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByAsignaturaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaId', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByComentarios() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comentarios', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByComentariosDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comentarios', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByEstudianteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteId', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByEstudianteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteId', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByFechaCalificacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCalificacion', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByFechaCalificacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCalificacion', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByNota() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nota', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> sortByNotaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nota', Sort.desc);
    });
  }
}

extension NotasQuerySortThenBy on QueryBuilder<Notas, Notas, QSortThenBy> {
  QueryBuilder<Notas, Notas, QAfterSortBy> thenByActividadId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actividadId', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByActividadIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'actividadId', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByAsignaturaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaId', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByAsignaturaIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'asignaturaId', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByComentarios() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comentarios', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByComentariosDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'comentarios', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByEstudianteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteId', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByEstudianteIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estudianteId', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByFechaCalificacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCalificacion', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByFechaCalificacionDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaCalificacion', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByNota() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nota', Sort.asc);
    });
  }

  QueryBuilder<Notas, Notas, QAfterSortBy> thenByNotaDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'nota', Sort.desc);
    });
  }
}

extension NotasQueryWhereDistinct on QueryBuilder<Notas, Notas, QDistinct> {
  QueryBuilder<Notas, Notas, QDistinct> distinctByActividadId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'actividadId');
    });
  }

  QueryBuilder<Notas, Notas, QDistinct> distinctByAsignaturaId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'asignaturaId');
    });
  }

  QueryBuilder<Notas, Notas, QDistinct> distinctByComentarios(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'comentarios', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<Notas, Notas, QDistinct> distinctByEstudianteId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'estudianteId');
    });
  }

  QueryBuilder<Notas, Notas, QDistinct> distinctByFechaCalificacion() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaCalificacion');
    });
  }

  QueryBuilder<Notas, Notas, QDistinct> distinctByNota() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'nota');
    });
  }
}

extension NotasQueryProperty on QueryBuilder<Notas, Notas, QQueryProperty> {
  QueryBuilder<Notas, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<Notas, int, QQueryOperations> actividadIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'actividadId');
    });
  }

  QueryBuilder<Notas, int, QQueryOperations> asignaturaIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'asignaturaId');
    });
  }

  QueryBuilder<Notas, String?, QQueryOperations> comentariosProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'comentarios');
    });
  }

  QueryBuilder<Notas, int, QQueryOperations> estudianteIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'estudianteId');
    });
  }

  QueryBuilder<Notas, DateTime?, QQueryOperations> fechaCalificacionProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaCalificacion');
    });
  }

  QueryBuilder<Notas, double, QQueryOperations> notaProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'nota');
    });
  }
}
