import 'package:yaabsa/ui/components/inputs/styled_form_fields.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:yaabsa/ui/components/feedback/progress_indicators.dart';
import 'package:yaabsa/util/l10n.dart';

class SignInAuthSection extends StatelessWidget {
  const SignInAuthSection({
    super.key,
    required this.useApiKey,
    required this.isLoading,
    this.canSubmit = true,
    required this.allowsLocal,
    required this.allowsOpenId,
    required this.openIdButtonText,
    required this.usernameController,
    required this.passwordController,
    required this.passwordFocusNode,
    required this.lockImportedIdentity,
    required this.apiKeyController,
    required this.onValidateAndSignIn,
    required this.onStartOpenIdConnect,
  });

  final bool useApiKey;
  final bool isLoading;
  final bool canSubmit;
  final bool allowsLocal;
  final bool allowsOpenId;
  final String openIdButtonText;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final FocusNode passwordFocusNode;
  final bool lockImportedIdentity;
  final TextEditingController apiKeyController;
  final VoidCallback onValidateAndSignIn;
  final VoidCallback onStartOpenIdConnect;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (useApiKey) ...[
          const SizedBox(height: 12),
          StyledTextField(
            controller: apiKeyController,
            enabled: !isLoading,
            obscureText: true,
            onSubmitted: (_) {
              if (!canSubmit) {
                return;
              }
              onValidateAndSignIn();
            },
            label: context.l10n.fieldApiKey,
            prefixIcon: const Icon(Icons.key_rounded),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: (isLoading || !canSubmit) ? null : onValidateAndSignIn,
            icon: isLoading
                ? SizedBox(
                    height: 18,
                    width: 18,
                    child: YaabsaCircularProgressIndicator(strokeWidth: 2, color: colorScheme.onPrimary),
                  )
                : const Icon(Icons.vpn_key_rounded),
            label: Text(isLoading ? context.l10n.statusSigningIn : context.l10n.authConnectWithApiKey),
          ),
        ] else if (allowsLocal) ...[
          const SizedBox(height: 18),
          AutofillGroup(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                StyledTextField(
                  controller: usernameController,
                  enabled: !isLoading && !lockImportedIdentity,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.username, AutofillHints.email],
                  label: context.l10n.fieldUsername,
                  prefixIcon: const Icon(Icons.person_outline_rounded),
                ),
                const SizedBox(height: 12),
                StyledTextField(
                  controller: passwordController,
                  focusNode: passwordFocusNode,
                  enabled: !isLoading,
                  obscureText: true,
                  enableSuggestions: false,
                  autocorrect: false,
                  autofillHints: const [AutofillHints.password],
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) {
                    if (!canSubmit) {
                      return;
                    }
                    TextInput.finishAutofillContext(shouldSave: true);
                    onValidateAndSignIn();
                  },
                  label: context.l10n.fieldPassword,
                  prefixIcon: const Icon(Icons.password_rounded),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: (isLoading || !canSubmit)
                ? null
                : () {
                    TextInput.finishAutofillContext(shouldSave: true);
                    onValidateAndSignIn();
                  },
            icon: isLoading
                ? SizedBox(
                    height: 18,
                    width: 18,
                    child: YaabsaCircularProgressIndicator(strokeWidth: 2, color: colorScheme.onPrimary),
                  )
                : const Icon(Icons.login_rounded),
            label: Text(isLoading ? context.l10n.statusSigningIn : context.l10n.actionSignIn),
          ),
        ],
        if (!useApiKey && allowsOpenId) ...[
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: (isLoading || !canSubmit) ? null : onStartOpenIdConnect,
            icon: const Icon(Icons.shield_outlined),
            label: Text(openIdButtonText),
          ),
        ],
        if (!useApiKey && !allowsLocal && !allowsOpenId) ...[
          const SizedBox(height: 12),
          Text(context.l10n.authNoSupportedMethod, style: textTheme.bodyMedium?.copyWith(color: colorScheme.error)),
        ],
      ],
    );
  }
}
