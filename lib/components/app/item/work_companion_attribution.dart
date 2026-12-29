import 'package:backend_core/backend_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:yaabsa/components/app/item/item_detail_components.dart';
import 'package:yaabsa/util/l10n.dart';

const _coreRepository = 'https://github.com/KodeStar/audiosilo-meta';
const _communityRepository = 'https://github.com/KodeStar/audiosilo-meta-community';
const _communityLicenseUrl = 'https://creativecommons.org/licenses/by-sa/4.0/';

ItemMetadataRowData coreDescriptionLicenseRow(BuildContext context) {
  final l10n = context.l10n;
  return ItemMetadataRowData(
    label: l10n.workDescriptionLicense,
    values: [
      _linkValue(context, label: 'CC0 1.0', url: 'https://creativecommons.org/publicdomain/zero/1.0/'),
      _linkValue(context, label: l10n.workMetadataRepository, url: _coreRepository),
    ],
  );
}

ItemMetadataRowData? communityContentLicenseRow(BuildContext context, WorkCompanionMetadata? work) {
  if (work == null) {
    return null;
  }

  final hasCommunityContent =
      work.communityDescription != null ||
      (work.characters.isNotEmpty && !work.generatedCharacters) ||
      (work.recaps.isNotEmpty && !work.generatedRecaps) ||
      (work.recapSummary != null && !work.generatedRecapSummary);
  final previousWorks = work.previousWorks
      .where((previous) => previous.recapSummary != null && !previous.generatedRecapSummary)
      .toList();
  if (!hasCommunityContent && previousWorks.isEmpty) {
    return null;
  }

  final attributedWork = hasCommunityContent ? work : previousWorks.first;
  final l10n = context.l10n;
  final reportedLicense = attributedWork.attributionLicense ?? attributedWork.communityDescriptionLicense;
  final license = reportedLicense == null || reportedLicense == 'CC-BY-SA-4.0' ? 'CC BY-SA 4.0' : reportedLicense;
  final licenseUrl = attributedWork.attributionLicenseUrl ?? (license == 'CC BY-SA 4.0' ? _communityLicenseUrl : null);
  final credit = attributedWork.attributionCredit;

  return ItemMetadataRowData(
    label: l10n.workCommunityContentLicense,
    values: [
      _linkValue(context, label: license, url: licenseUrl),
      if (credit != null) _linkValue(context, label: credit, url: hasCommunityContent ? work.sourceUrl : null),
      _linkValue(context, label: l10n.workMetadataRepository, url: _communityRepository),
    ],
  );
}

ItemLinkValue _linkValue(BuildContext context, {required String label, String? url}) {
  final uri = Uri.tryParse(url ?? '');
  if (uri == null || uri.scheme != 'https' || uri.host.isEmpty || uri.userInfo.isNotEmpty) {
    return ItemLinkValue(label: label);
  }

  return ItemLinkValue(
    label: label,
    onTap: () async {
      final l10n = context.l10n;
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.workExternalLinkTitle),
          content: Text(l10n.workExternalLinkWarning(uri.host)),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: Text(l10n.actionCancel)),
            FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: Text(l10n.actionContinue)),
          ],
        ),
      );
      if (!context.mounted || confirmed != true) {
        return;
      }

      try {
        if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          return;
        }
      } catch (_) {}

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.workExternalLinkFailed)));
      }
    },
  );
}
