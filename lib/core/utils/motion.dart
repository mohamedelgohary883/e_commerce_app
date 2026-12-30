import 'package:flutter/widgets.dart';

/// True when the platform asks apps to reduce motion.
bool reduceMotion(BuildContext context) =>
    MediaQuery.maybeOf(context)?.disableAnimations ?? false;
