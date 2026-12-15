import 'package:flutter_test/flutter_test.dart';
import 'package:lianlian_shiguang/widgets/feedback_attachment_gallery.dart';

void main() {
  test('legacy single image', () {
    expect(feedbackAttachmentUrls({'imageUrl':'https://example.com/a'}), ['https://example.com/a']);
  });
  test('new list wins and deduplicates', () {
    expect(feedbackAttachmentUrls({'imageUrls':['a','a','b','c','d'], 'imageUrl':'legacy'}), ['a','b','c']);
  });
  test('empty array falls back to legacy', () {
    expect(feedbackAttachmentUrls({'imageUrls':[], 'imageUrl':'legacy'}), ['legacy']);
  });
  test('invalid entries ignored', () {
    expect(feedbackAttachmentUrls({'imageUrls':[null,5,'','  ']}), isEmpty);
  });
}
