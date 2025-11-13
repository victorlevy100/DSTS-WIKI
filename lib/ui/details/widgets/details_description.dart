import 'package:digimon_story_time_stranger_wiki_evolutions/l10n/app_localizations.dart';
import 'package:digimon_story_time_stranger_wiki_evolutions/ui/core/ui/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class DigimonDescription extends StatefulWidget {
  final String description;
  final String wikiUrl;
  final ScrollController? scrollController;
      
  const DigimonDescription({
    required this.description,
    required this.wikiUrl,
    this.scrollController,
    super.key,
  });

  @override
  State<DigimonDescription> createState() => _DigimonDescriptionState();
}

class _DigimonDescriptionState extends State<DigimonDescription> {
  bool expanded = false;
  bool showButton = false;
  final GlobalKey _buttonKey = GlobalKey();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkTextOverflow();
    });
  }

  void _checkTextOverflow() {
    final textSpan = TextSpan(
      text: widget.description,
      style: const TextStyle(fontSize: 18),
    );
    final tp = TextPainter(
      text: textSpan,
      maxLines: 4,
      textDirection: TextDirection.ltr,
    );
    tp.layout(maxWidth: MediaQuery.of(context).size.width - 16);
    if (tp.didExceedMaxLines != showButton) {
      setState(() {
        showButton = tp.didExceedMaxLines;
      });
    }
  }

  void _scrollToButton() {
    if (widget.scrollController != null && _buttonKey.currentContext != null) {
      final box = _buttonKey.currentContext!.findRenderObject() as RenderBox;
      final scrollBox = context.findRenderObject() as RenderBox;
      final buttonOffset = box
          .localToGlobal(Offset.zero, ancestor: scrollBox)
          .dy;
      widget.scrollController!.animateTo(
        widget.scrollController!.offset +
            buttonOffset -
            700,
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: MediumText(
            widget.description,
            align: TextAlign.justify,
            fontSize: 18,
            maxLines: expanded ? null : 4,
            overflow: expanded ? TextOverflow.visible : TextOverflow.ellipsis,
            height: 1.8,
          ),
        ),
        if (showButton)
          Center(
            child: TextButton(
              key: _buttonKey,
              child: Text(
                expanded ? AppLocalizations.of(context)!.detailsShowLess : AppLocalizations.of(context)!.detailsShowMore,
                style: const TextStyle(fontSize: 18),
              ),
              onPressed: () {
                setState(() {
                  expanded = !expanded;
                });
                if (!expanded) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _scrollToButton();
                  });
                }
              },
            ),
          ),
        if (widget.wikiUrl.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(8),
            child: InkWell(
              child: MediumText(
                AppLocalizations.of(context)!.detailsSource(widget.wikiUrl),
                style: const TextStyle(color: Colors.blue),
              ),
              onTap: () => launchUrl(Uri.parse(widget.wikiUrl)),
            ),
          ),
      ],
    );
  }
}
