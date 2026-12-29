import 'package:backend_abs/backend_abs.dart';
import 'package:backend_core/backend_core.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

void main(){
late RequestOptions request;
late Object body;
late BackendMetadataSearch search;
setUp((){
final dio=Dio();
dio.interceptors.add(InterceptorsWrapper(onRequest:(options,handler){
request=options;
handler.resolve(Response(requestOptions:options,statusCode:200,data:body));
}));
final backend=AbsBackend(dio:dio,baseUrl:'https://example.test');
addTearDown(backend.dispose);
search=backend.metadataSearch;
});
test('book candidates retain series sequence, contributors, tags and fractional minutes',()async{
body=[{'title':' Dune ','author':' Frank Herbert, Frank Herbert ','narrator':'Simon Vance, Scott Brick','series':[{'series':'Dune','sequence':1}],'genres':['Science fiction'],'tags':['Classic'],'duration':10.5,'publishedYear':1965,'asin':'ABC','abridged':false}];
final result=(await search.searchMetadata(itemId:'book',query:'Dune',provider:'audible',author:'Frank Herbert',fallbackTitleOnly:true)).single;
expect(request.path,'/api/search/books');
expect(request.queryParameters,{'id':'book','title':'Dune','provider':'audible','author':'Frank Herbert','fallbackTitleOnly':'1'});
expect(result.title,'Dune');
expect(result.authors,['Frank Herbert']);
expect(result.narrators,['Simon Vance','Scott Brick']);
expect(result.series.single,const SeriesReference(name:'Dune',sequence:'1'));
expect(result.runtime,const Duration(seconds:630));
expect(result.tags,['Classic']);
expect(result.genres,['Science fiction']);
expect(result.publishedYear,'1965');
expect(result.asin,'ABC');
expect(result.abridged,isFalse);
});
test('podcast search sends term and maps the artist',()async{
body=[{'title':'Radio','artistName':'Publisher','explicit':true}];
final result=(await search.searchMetadata(query:'Radio',podcast:true)).single;
expect(request.path,'/api/search/podcasts');
expect(request.queryParameters,{'term':'Radio'});
expect(result.authors,['Publisher']);
expect(result.explicit,isTrue);
});
test('empty arrays are valid and malformed entries fail',()async{
body=[];
expect(await search.searchMetadata(query:'Unknown'),isEmpty);
body=['bad row'];
await expectLater(search.searchMetadata(query:'Unknown'),throwsA(isA<BackendException>()));
});
}
