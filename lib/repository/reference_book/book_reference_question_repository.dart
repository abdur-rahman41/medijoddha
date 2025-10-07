import 'package:medijoddha/data/error/failure.dart';
import 'package:medijoddha/data/network/network_service_api.dart';
import 'package:medijoddha/model/reference_book/book_reference_question_model.dart';
import 'package:medijoddha/resources/url/api_endpoints.dart';

class BookReferenceQuestionRepository {

  final _networkServiceApi = NetworkServiceApi();

  Future<BookReferenceQuestionModel> fetchQuestions(int topicId, int bookId) async{
    try{
      var response = await _networkServiceApi.getApi('${ApiEndpoints.referenceBookQuestion}$topicId/bookRef/$bookId');
      return BookReferenceQuestionModel.fromJson(response);
    }on Failure catch(error){
      throw Failure(error.message);
    }
  }
}