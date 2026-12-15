import 'package:flutter/material.dart';

// The new array is authoritative. Fall back to the old single-image field.
List<String> feedbackAttachmentUrls(Map<String, dynamic> report) {
  final raw = report['imageUrls'];
  final urls = <String>{};
  if (raw is List) {
    for (final item in raw) {
      if (item is String && item.trim().isNotEmpty) urls.add(item.trim());
      if (urls.length >= 3) break;
    }
  }
  final legacy = report['imageUrl'];
  if (urls.isEmpty && legacy is String && legacy.trim().isNotEmpty) {
    urls.add(legacy.trim());
  }
  return urls.toList(growable: false);
}

class FeedbackAttachmentGallery extends StatelessWidget {
  final List<String> urls;
  const FeedbackAttachmentGallery({super.key, required this.urls});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(
      children: [for (var i = 0; i < urls.length; i++)
        Padding(padding: const EdgeInsets.only(right: 8), child: InkWell(
          onTap: () => showDialog<void>(context: context, builder: (_) =>
              _FeedbackAttachmentDialog(urls: urls, initialIndex: i)),
          child: ClipRRect(borderRadius: BorderRadius.circular(12), child: Stack(
            children: [Image.network(urls[i], width: 150, height: 120, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => const SizedBox(width: 150, height: 120,
                child: Icon(Icons.broken_image_outlined))),
              Positioned(right: 5, bottom: 5, child: Container(
                padding: const EdgeInsets.all(4), color: Colors.black54,
                child: Text('${i+1}/${urls.length}', style: const TextStyle(color: Colors.white)),
              )),
            ],
          )),
        )),
      ],
    ));
  }
}

class _FeedbackAttachmentDialog extends StatefulWidget {
  final List<String> urls;
  final int initialIndex;
  const _FeedbackAttachmentDialog({required this.urls, required this.initialIndex});
  @override
  State<_FeedbackAttachmentDialog> createState() => _FeedbackAttachmentDialogState();
}
class _FeedbackAttachmentDialogState extends State<_FeedbackAttachmentDialog> {
  late final PageController _controller;
  late int _index;
  @override
  void initState() {
    super.initState();
    _index = widget.initialIndex;
    _controller = PageController(initialPage: _index);
  }
  @override
  void dispose() { _controller.dispose(); super.dispose(); }
  void _go(int index) {
    _controller.animateToPage(index, duration: const Duration(milliseconds: 220), curve: Curves.easeOut);
  }
  @override
  Widget build(BuildContext context) {
    return Dialog(child: SizedBox(width: 800, height: MediaQuery.sizeOf(context).height * .75,
      child: Column(children: [
        Row(children: [
          IconButton(onPressed: _index > 0 ? () => _go(_index-1) : null, icon: const Icon(Icons.chevron_left)),
          Expanded(child: Text('${_index+1}/${widget.urls.length}', textAlign: TextAlign.center)),
          IconButton(onPressed: _index+1 < widget.urls.length ? () => _go(_index+1) : null, icon: const Icon(Icons.chevron_right)),
          IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
        ]),
        Expanded(child: PageView.builder(controller: _controller, itemCount: widget.urls.length,
          onPageChanged: (i) => setState(() => _index = i),
          itemBuilder: (_, i) => InteractiveViewer(child: Center(child: Image.network(widget.urls[i],
            fit: BoxFit.contain, errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined, size: 48)))),
        )),
      ]),
    ));
  }
}
