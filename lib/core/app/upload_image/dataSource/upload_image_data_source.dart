import 'package:image_picker/image_picker.dart';
import 'package:tele_store/core/app/upload_image/model/upload_image_response.dart';
import 'package:tele_store/core/serves/graphql/api_service.dart';

class UploadImageDataSource {
  const UploadImageDataSource(this._api);

  final ApiService _api;

  Future<UploadImageResponse> uploadImage({required XFile imageFile}) {
    return _api.uploadImage(imageFile);
  }
}
