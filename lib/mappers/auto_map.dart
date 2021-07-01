import 'package:automap/automap.dart';

abstract class IAutomap<TSource, TDest> {
  TDest map(TSource source);
}

class Automap<TSource, TDest> implements IAutomap<TSource, TDest> {
  final AutoMapper _mapper;

  Automap(this._mapper);

  @override
  TDest map(TSource source) => _mapper.map<TSource, TDest>(source);
}