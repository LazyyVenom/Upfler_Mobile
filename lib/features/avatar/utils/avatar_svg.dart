import 'package:flutter/material.dart';
import 'package:upfler_mobile/features/avatar/data/avatar_presets.dart';
import 'package:upfler_mobile/features/avatar/models/pixel_avatar_config.dart';

String avatarDataUri(PixelAvatarConfig config) =>
    'data:image/svg+xml;utf8,${Uri.encodeComponent(avatarSvgMarkup(config))}';

String avatarSvgMarkup(PixelAvatarConfig config) {
  final skin = skinPalettes[config.skinTone.name] ?? skinPalettes['peach']!;
  final skinBase = avatarHex(skin.base);
  final skinShadow = avatarHex(skin.shadow);
  final hair = hairPalettes[config.hairColor.name] ?? hairPalettes['brown']!;
  final hairBase = avatarHex(hair.base);
  final hairHighlight = avatarHex(hair.highlight);
  final eye = eyePalettes[config.eyeColor.name] ?? eyePalettes['dark']!;
  final eyeIris = avatarHex(eye.iris);
  final eyePupil = avatarHex(eye.pupil);
  final headwearColor =
      headwearPalettes[config.headwearColor.name] ?? headwearPalettes['red']!;
  final hwBase = avatarHex(headwearColor.base);
  final hwShadow = avatarHex(headwearColor.shadow);
  final hwAccent = avatarHex(headwearColor.accent);
  final glassesColor =
      glassesPalettes[config.glassesColor.name] ?? glassesPalettes['black']!;
  final glLens = avatarHex(glassesColor.lens);
  final glGlint = avatarHex(glassesColor.glint);
  final shirt = shirtPalettes[config.shirtColor.name] ?? shirtPalettes['navy']!;
  final shirtBase = avatarHex(shirt.base);
  final shirtCollar = avatarHex(shirt.collar);
  final headShape = config.headShape.name;
  final hairStyle = config.hairStyle.name;
  final eyebrows = config.eyebrows.name;
  final eyes = config.eyes.name;
  final mouth = config.mouth.name;
  final facialHair = config.facialHair.name;
  final headwear = config.headwear.name;
  final glasses = config.glasses.name;
  final accessory = config.accessory.name;
  final aura = config.aura.name;
  final outline = avatarHex(avatarOutline);

  final shirtMarkup =
      '<rect x="11" y="22" width="10" height="5" fill="$outline"/><rect x="12" y="22" width="8" height="5" fill="$skinBase"/><rect x="12" y="22" width="8" height="3" fill="$skinShadow"/><polygon points="9,27 23,27 23,28 25,28 25,29 27,29 27,30 29,30 29,32 3,32 3,30 5,30 5,29 7,29 7,28 9,28" fill="$outline"/><polygon points="10,28 22,28 22,29 24,29 24,30 26,30 26,31 28,31 28,32 4,32 4,31 6,31 6,30 8,30 8,29 10,29" fill="$shirtBase"/><rect x="12" y="27" width="8" height="1" fill="$outline"/><rect x="11" y="27" width="1" height="1" fill="$shirtCollar"/><rect x="20" y="27" width="1" height="1" fill="$shirtCollar"/><rect x="12" y="28" width="8" height="1" fill="$shirtCollar"/>';

  var jawMarkup = '';
  if (headShape == 'square') {
    jawMarkup =
        '<rect x="7" y="22" width="18" height="2" fill="$outline"/><rect x="8" y="22" width="16" height="2" fill="$skinBase"/><rect x="9" y="24" width="14" height="2" fill="$outline"/><rect x="10" y="24" width="12" height="1" fill="$skinShadow"/>';
  } else if (headShape == 'round') {
    jawMarkup =
        '<rect x="8" y="22" width="16" height="1" fill="$outline"/><rect x="9" y="22" width="14" height="1" fill="$skinBase"/><rect x="9" y="23" width="14" height="1" fill="$outline"/><rect x="10" y="23" width="12" height="1" fill="$skinBase"/><rect x="11" y="24" width="10" height="1" fill="$outline"/><rect x="12" y="24" width="8" height="1" fill="$skinShadow"/>';
  } else {
    jawMarkup =
        '<rect x="8" y="22" width="16" height="2" fill="$outline"/><rect x="9" y="22" width="14" height="1" fill="$skinBase"/><rect x="10" y="23" width="12" height="2" fill="$outline"/><rect x="11" y="23" width="10" height="1" fill="$skinShadow"/><rect x="12" y="24" width="8" height="1" fill="$outline"/>';
  }

  final headMarkup =
      '<rect x="4" y="13" width="3" height="6" fill="$outline"/><rect x="5" y="14" width="2" height="4" fill="$skinBase"/><rect x="5" y="15" width="1" height="2" fill="$skinShadow"/><rect x="25" y="13" width="3" height="6" fill="$outline"/><rect x="25" y="14" width="2" height="4" fill="$skinBase"/><rect x="26" y="15" width="1" height="2" fill="$skinShadow"/><rect x="6" y="8" width="20" height="15" fill="$outline"/><rect x="7" y="8" width="18" height="14" fill="$skinBase"/>$jawMarkup';

  var accentMarkup = '';
  if (accessory == 'blush') {
    accentMarkup =
        '<rect x="9" y="17" width="3" height="1" fill="${avatarHex(avatarBlush)}" opacity="0.65"/><rect x="19" y="17" width="3" height="1" fill="${avatarHex(avatarBlush)}" opacity="0.65"/>';
  } else if (accessory == 'earring') {
    if (headwear == 'headphones') {
      accentMarkup =
          '<rect x="4" y="21" width="2" height="2" fill="${avatarHex(avatarEarringGold)}"/><rect x="4" y="21" width="1" height="1" fill="${avatarHex(avatarEarringShine)}"/><rect x="26" y="21" width="2" height="2" fill="${avatarHex(avatarEarringGold)}"/><rect x="27" y="21" width="1" height="1" fill="${avatarHex(avatarEarringShine)}"/>';
    } else {
      accentMarkup =
          '<rect x="4" y="17" width="2" height="2" fill="${avatarHex(avatarEarringGold)}"/><rect x="4" y="17" width="1" height="1" fill="${avatarHex(avatarEarringShine)}"/><rect x="26" y="17" width="2" height="2" fill="${avatarHex(avatarEarringGold)}"/><rect x="27" y="17" width="1" height="1" fill="${avatarHex(avatarEarringShine)}"/>';
    }
  }

  var browsMarkup = '';
  if (eyebrows == 'intense') {
    browsMarkup =
        '<g fill="$outline"><rect x="8" y="11" width="2" height="1"/><rect x="10" y="12" width="3" height="1"/><rect x="18" y="12" width="3" height="1"/><rect x="21" y="11" width="2" height="1"/></g>';
  } else if (eyebrows == 'raised') {
    browsMarkup =
        '<g fill="$outline"><rect x="8" y="12" width="4" height="1"/><rect x="19" y="10" width="4" height="1"/></g>';
  } else if (eyebrows == 'soft') {
    browsMarkup =
        '<g fill="$outline"><rect x="8" y="12" width="3" height="1"/><rect x="10" y="11" width="2" height="1"/><rect x="19" y="11" width="2" height="1"/><rect x="20" y="12" width="3" height="1"/></g>';
  } else {
    browsMarkup =
        '<g fill="$outline"><rect x="8" y="12" width="4" height="1"/><rect x="19" y="12" width="4" height="1"/></g>';
  }

  var leftEyeMarkup = '';
  var rightEyeMarkup = '';
  if (eyes == 'happy') {
    leftEyeMarkup =
        '<rect x="9" y="15" width="1" height="1" fill="$outline"/><rect x="10" y="14" width="2" height="1" fill="$outline"/><rect x="12" y="15" width="1" height="1" fill="$outline"/>';
    rightEyeMarkup =
        '<rect x="18" y="15" width="1" height="1" fill="$outline"/><rect x="19" y="14" width="2" height="1" fill="$outline"/><rect x="21" y="15" width="1" height="1" fill="$outline"/>';
  } else if (eyes == 'cool') {
    leftEyeMarkup =
        '<rect x="9" y="14" width="4" height="2" fill="$outline"/><rect x="10" y="15" width="2" height="1" fill="$eyeIris"/><rect x="10" y="15" width="1" height="1" fill="${avatarHex(avatarWhite)}"/>';
    rightEyeMarkup =
        '<rect x="18" y="14" width="4" height="2" fill="$outline"/><rect x="19" y="15" width="2" height="1" fill="$eyeIris"/><rect x="19" y="15" width="1" height="1" fill="${avatarHex(avatarWhite)}"/>';
  } else if (eyes == 'focused') {
    leftEyeMarkup =
        '<rect x="9" y="15" width="3" height="2" fill="$outline"/><rect x="9" y="15" width="1" height="1" fill="${avatarHex(avatarWhite)}"/>';
    rightEyeMarkup =
        '<rect x="19" y="15" width="3" height="2" fill="$outline"/><rect x="19" y="15" width="1" height="1" fill="${avatarHex(avatarWhite)}"/>';
  } else if (eyes == 'wink') {
    leftEyeMarkup =
        '<rect x="9" y="14" width="3" height="3" fill="$outline"/><rect x="9" y="15" width="2" height="2" fill="$eyeIris"/><rect x="10" y="15" width="1" height="1" fill="$eyePupil"/><rect x="9" y="14" width="1" height="1" fill="${avatarHex(avatarWhite)}"/>';
    rightEyeMarkup =
        '<rect x="18" y="14" width="1" height="1" fill="$outline"/><rect x="19" y="15" width="4" height="1" fill="$outline"/>';
  } else {
    leftEyeMarkup =
        '<rect x="9" y="14" width="3" height="3" fill="$outline"/><rect x="9" y="15" width="2" height="2" fill="$eyeIris"/><rect x="10" y="15" width="1" height="1" fill="$eyePupil"/><rect x="9" y="14" width="1" height="1" fill="${avatarHex(avatarWhite)}"/>';
    rightEyeMarkup =
        '<rect x="19" y="14" width="3" height="3" fill="$outline"/><rect x="19" y="15" width="2" height="2" fill="$eyeIris"/><rect x="20" y="15" width="1" height="1" fill="$eyePupil"/><rect x="19" y="14" width="1" height="1" fill="${avatarHex(avatarWhite)}"/>';
  }

  var facialHairMarkup = '';
  if (facialHair == 'shaved' || facialHair == 'stubble') {
    facialHairMarkup =
        '<g fill="$outline" opacity="0.35"><rect x="12" y="18" width="1" height="1"/><rect x="14" y="18" width="1" height="1"/><rect x="17" y="18" width="1" height="1"/><rect x="19" y="18" width="1" height="1"/><rect x="7" y="18" width="1" height="1"/><rect x="8" y="19" width="1" height="1"/><rect x="7" y="20" width="1" height="1"/><rect x="9" y="21" width="1" height="1"/><rect x="24" y="18" width="1" height="1"/><rect x="23" y="19" width="1" height="1"/><rect x="24" y="20" width="1" height="1"/><rect x="22" y="21" width="1" height="1"/><rect x="11" y="21" width="1" height="1"/><rect x="13" y="21" width="1" height="1"/><rect x="15" y="21" width="1" height="1"/><rect x="18" y="21" width="1" height="1"/><rect x="20" y="21" width="1" height="1"/><rect x="10" y="22" width="1" height="1"/><rect x="12" y="22" width="1" height="1"/><rect x="14" y="22" width="1" height="1"/><rect x="17" y="22" width="1" height="1"/><rect x="19" y="22" width="1" height="1"/><rect x="21" y="22" width="1" height="1"/><rect x="11" y="23" width="1" height="1"/><rect x="13" y="23" width="1" height="1"/><rect x="15" y="23" width="1" height="1"/><rect x="18" y="23" width="1" height="1"/><rect x="12" y="24" width="1" height="1"/><rect x="14" y="24" width="1" height="1"/><rect x="17" y="24" width="1" height="1"/></g>';
  } else if (facialHair == 'mustache') {
    facialHairMarkup =
        '<rect x="11" y="18" width="10" height="2" fill="$outline"/><rect x="12" y="18" width="8" height="1" fill="$hairBase"/><rect x="10" y="19" width="1" height="1" fill="$outline"/><rect x="21" y="19" width="1" height="1" fill="$outline"/>';
  } else if (facialHair == 'lightBeard') {
    facialHairMarkup =
        '<rect x="6" y="16" width="2" height="6" fill="$outline"/><rect x="7" y="17" width="1" height="4" fill="$hairBase"/><rect x="24" y="16" width="2" height="6" fill="$outline"/><rect x="24" y="17" width="1" height="4" fill="$hairBase"/><rect x="8" y="21" width="3" height="2" fill="$outline"/><rect x="8" y="21" width="2" height="1" fill="$hairBase"/><rect x="21" y="21" width="3" height="2" fill="$outline"/><rect x="22" y="21" width="2" height="1" fill="$hairBase"/><rect x="10" y="23" width="12" height="2" fill="$outline"/><rect x="11" y="23" width="10" height="1" fill="$hairBase"/><rect x="12" y="24" width="8" height="1" fill="$outline"/><rect x="11" y="18" width="10" height="2" fill="$outline"/><rect x="12" y="18" width="8" height="2" fill="$hairBase"/><rect x="10" y="19" width="1" height="1" fill="$outline"/><rect x="21" y="19" width="1" height="1" fill="$outline"/><rect x="13" y="18" width="2" height="1" fill="$hairHighlight"/><rect x="17" y="18" width="2" height="1" fill="$hairHighlight"/>';
  } else if (facialHair == 'beard') {
    var mouthSlot = '';
    if (mouth == 'grin') {
      mouthSlot =
          '<rect x="12" y="19" width="8" height="2" fill="$outline"/><rect x="13" y="19" width="6" height="1" fill="${avatarHex(avatarWhite)}"/>';
    } else if (mouth == 'smirk') {
      mouthSlot =
          '<rect x="13" y="19" width="6" height="2" fill="$outline"/><rect x="14" y="19" width="4" height="1" fill="${avatarHex(avatarRed)}"/>';
    } else if (mouth == 'smile') {
      mouthSlot =
          '<rect x="13" y="19" width="6" height="2" fill="$outline"/><rect x="14" y="19" width="4" height="1" fill="${avatarHex(avatarRed)}"/>';
    } else {
      mouthSlot = '<rect x="13" y="19" width="6" height="1" fill="$outline"/>';
    }

    facialHairMarkup =
        '<rect x="6" y="16" width="2" height="6" fill="$outline"/><rect x="7" y="17" width="1" height="5" fill="$hairBase"/><rect x="24" y="16" width="2" height="6" fill="$outline"/><rect x="24" y="17" width="1" height="5" fill="$hairBase"/><rect x="7" y="21" width="18" height="4" fill="$outline"/><rect x="8" y="21" width="16" height="3" fill="$hairBase"/><rect x="9" y="24" width="14" height="2" fill="$outline"/><rect x="10" y="24" width="12" height="1" fill="$hairBase"/><rect x="11" y="25" width="10" height="1" fill="$outline"/><rect x="10" y="18" width="12" height="2" fill="$outline"/><rect x="11" y="18" width="10" height="1" fill="$hairBase"/><rect x="10" y="19" width="1" height="1" fill="$outline"/><rect x="21" y="19" width="1" height="1" fill="$outline"/><rect x="12" y="19" width="8" height="2" fill="$skinBase"/>$mouthSlot';
  }

  var mouthMarkup = '';
  if (facialHair != 'beard') {
    if (mouth == 'smirk') {
      mouthMarkup =
          '<rect x="14" y="22" width="4" height="1" fill="$outline"/><rect x="18" y="21" width="2" height="1" fill="$outline"/>';
    } else if (mouth == 'grin') {
      mouthMarkup =
          '<rect x="13" y="20" width="6" height="3" fill="$outline"/><rect x="14" y="20" width="4" height="2" fill="${avatarHex(avatarWhite)}"/><rect x="14" y="22" width="4" height="1" fill="${avatarHex(avatarRed)}"/>';
    } else if (mouth == 'neutral') {
      mouthMarkup =
          '<rect x="14" y="21" width="4" height="1" fill="$outline"/>';
    } else {
      mouthMarkup =
          '<rect x="13" y="21" width="1" height="1" fill="$outline"/><rect x="14" y="22" width="4" height="1" fill="$outline"/><rect x="18" y="21" width="1" height="1" fill="$outline"/>';
    }
  }

  final hasHat = headwear == 'trainerCap' || headwear == 'beanie';
  final hasHeadwearExceptBandana = headwear != 'none' && headwear != 'bandana';

  var hairFrontMarkup = '';
  if (hairStyle == 'spiky') {
    final topSpikes = !hasHeadwearExceptBandana
        ? '<rect x="8" y="2" width="3" height="3" fill="$outline"/><rect x="9" y="3" width="1" height="2" fill="$hairBase"/><rect x="13" y="1" width="4" height="4" fill="$outline"/><rect x="14" y="2" width="2" height="3" fill="$hairBase"/><rect x="14" y="2" width="1" height="2" fill="$hairHighlight"/><rect x="19" y="2" width="4" height="3" fill="$outline"/><rect x="20" y="3" width="2" height="2" fill="$hairBase"/><rect x="24" y="4" width="3" height="3" fill="$outline"/><rect x="24" y="5" width="2" height="2" fill="$hairBase"/>'
        : '';
    hairFrontMarkup =
        '$topSpikes<rect x="5" y="5" width="22" height="6" fill="$outline"/><rect x="6" y="5" width="20" height="6" fill="$hairBase"/><rect x="8" y="6" width="15" height="2" fill="$hairHighlight"/><rect x="6" y="9" width="3" height="4" fill="$outline"/><rect x="7" y="9" width="2" height="3" fill="$hairBase"/><rect x="7" y="12" width="1" height="1" fill="$outline"/><rect x="13" y="8" width="5" height="3" fill="$outline"/><rect x="14" y="8" width="3" height="2" fill="$hairBase"/><rect x="23" y="9" width="3" height="4" fill="$outline"/><rect x="23" y="9" width="2" height="3" fill="$hairBase"/><rect x="24" y="12" width="1" height="1" fill="$outline"/>';
  } else if (hairStyle == 'messy') {
    final topMessy = !hasHat
        ? '<rect x="7" y="3" width="3" height="3" fill="$outline"/><rect x="8" y="4" width="1" height="2" fill="$hairBase"/><rect x="11" y="2" width="4" height="4" fill="$outline"/><rect x="12" y="3" width="2" height="3" fill="$hairBase"/><rect x="17" y="2" width="4" height="4" fill="$outline"/><rect x="18" y="3" width="2" height="3" fill="$hairBase"/><rect x="22" y="3" width="4" height="3" fill="$outline"/><rect x="23" y="4" width="2" height="2" fill="$hairBase"/>'
        : '';
    hairFrontMarkup =
        '$topMessy<rect x="5" y="5" width="22" height="7" fill="$outline"/><rect x="6" y="6" width="20" height="6" fill="$hairBase"/><rect x="6" y="9" width="4" height="4" fill="$outline"/><rect x="7" y="9" width="2" height="3" fill="$hairBase"/><rect x="12" y="8" width="7" height="3" fill="$outline"/><rect x="13" y="8" width="5" height="2" fill="$hairBase"/><rect x="22" y="9" width="4" height="4" fill="$outline"/><rect x="23" y="9" width="2" height="3" fill="$hairBase"/>';
  } else if (hairStyle == 'sidePart') {
    final topDome = !hasHat
        ? '<rect x="8" y="3" width="16" height="4" fill="$outline"/>'
        : '';
    hairFrontMarkup =
        '$topDome<rect x="6" y="5" width="20" height="6" fill="$outline"/><rect x="9" y="4" width="14" height="4" fill="$hairBase"/><rect x="7" y="5" width="18" height="6" fill="$hairBase"/><rect x="9" y="5" width="12" height="2" fill="$hairHighlight"/><rect x="6" y="9" width="4" height="5" fill="$outline"/><rect x="7" y="9" width="2" height="4" fill="$hairBase"/><rect x="10" y="8" width="10" height="3" fill="$outline"/><rect x="10" y="8" width="9" height="2" fill="$hairBase"/><rect x="23" y="9" width="3" height="3" fill="$outline"/><rect x="23" y="9" width="2" height="2" fill="$hairBase"/>';
  } else if (hairStyle == 'curly') {
    final topCurls = !hasHat
        ? '<rect x="7" y="2" width="5" height="4" fill="$outline"/><rect x="8" y="3" width="3" height="3" fill="$hairBase"/><rect x="13" y="2" width="5" height="4" fill="$outline"/><rect x="14" y="3" width="3" height="3" fill="$hairBase"/><rect x="19" y="2" width="5" height="4" fill="$outline"/><rect x="20" y="3" width="3" height="3" fill="$hairBase"/>'
        : '';
    hairFrontMarkup =
        '$topCurls<rect x="5" y="5" width="22" height="7" fill="$outline"/><rect x="6" y="6" width="20" height="6" fill="$hairBase"/><rect x="4" y="8" width="4" height="5" fill="$outline"/><rect x="5" y="9" width="2" height="4" fill="$hairBase"/><rect x="24" y="8" width="4" height="5" fill="$outline"/><rect x="25" y="9" width="2" height="4" fill="$hairBase"/><rect x="9" y="9" width="14" height="2" fill="$outline"/><rect x="10" y="9" width="12" height="1" fill="$hairBase"/>';
  } else if (hairStyle == 'buzz') {
    hairFrontMarkup =
        '<rect x="7" y="5" width="18" height="5" fill="$outline"/><rect x="6" y="7" width="20" height="4" fill="$outline"/><rect x="8" y="6" width="16" height="4" fill="$hairBase"/><rect x="7" y="7" width="18" height="3" fill="$hairBase"/><rect x="8" y="8" width="16" height="1" fill="$hairHighlight" opacity="0.6"/><rect x="6" y="9" width="2" height="4" fill="$outline"/><rect x="7" y="9" width="1" height="3" fill="$hairBase"/><rect x="24" y="9" width="2" height="4" fill="$outline"/><rect x="24" y="9" width="1" height="3" fill="$hairBase"/>';
  } else {
    final topTufts = !hasHat
        ? '<rect x="9" y="3" width="2" height="2" fill="$outline"/><rect x="15" y="3" width="3" height="2" fill="$outline"/><rect x="23" y="4" width="2" height="2" fill="$outline"/>'
        : '';
    hairFrontMarkup =
        '$topTufts<rect x="6" y="5" width="20" height="7" fill="$outline"/><rect x="5" y="7" width="22" height="6" fill="$outline"/><rect x="7" y="5" width="18" height="6" fill="$hairBase"/><rect x="6" y="7" width="20" height="5" fill="$hairBase"/><rect x="8" y="6" width="15" height="2" fill="$hairHighlight"/><rect x="5" y="8" width="3" height="9" fill="$outline"/><rect x="6" y="8" width="2" height="8" fill="$hairBase"/><rect x="24" y="8" width="3" height="9" fill="$outline"/><rect x="24" y="8" width="2" height="8" fill="$hairBase"/><rect x="6" y="9" width="3" height="4" fill="$outline"/><rect x="7" y="9" width="2" height="3" fill="$hairBase"/><rect x="10" y="8" width="4" height="3" fill="$outline"/><rect x="11" y="8" width="3" height="2" fill="$hairBase"/><rect x="16" y="8" width="4" height="3" fill="$outline"/><rect x="17" y="8" width="3" height="2" fill="$hairBase"/><rect x="23" y="9" width="3" height="4" fill="$outline"/><rect x="23" y="9" width="2" height="3" fill="$hairBase"/>';
  }

  var headwearMarkup = '';
  if (headwear == 'trainerCap') {
    headwearMarkup =
        '<rect x="5" y="3" width="22" height="7" fill="$outline"/><rect x="6" y="4" width="20" height="6" fill="$hwBase"/><rect x="11" y="4" width="10" height="5" fill="$hwAccent"/><rect x="14" y="5" width="4" height="3" fill="$hwBase"/><rect x="4" y="9" width="24" height="3" fill="$outline"/><rect x="5" y="9" width="22" height="2" fill="$hwShadow"/>';
  } else if (headwear == 'beanie') {
    headwearMarkup =
        '<rect x="5" y="2" width="22" height="8" fill="$outline"/><rect x="6" y="3" width="20" height="7" fill="$hwBase"/><rect x="9" y="3" width="14" height="2" fill="$hwAccent"/><rect x="4" y="8" width="24" height="4" fill="$outline"/><rect x="5" y="9" width="22" height="2" fill="$hwShadow"/><rect x="14" y="1" width="4" height="3" fill="$outline"/><rect x="15" y="1" width="2" height="2" fill="$hwAccent"/>';
  } else if (headwear == 'headphones') {
    headwearMarkup =
        '<rect x="6" y="2" width="20" height="4" fill="$outline"/><rect x="7" y="3" width="18" height="2" fill="$hwAccent"/><rect x="2" y="11" width="5" height="11" fill="$outline"/><rect x="3" y="12" width="3" height="9" fill="$hwBase"/><rect x="3" y="15" width="3" height="3" fill="$hwAccent"/><rect x="25" y="11" width="5" height="11" fill="$outline"/><rect x="26" y="12" width="3" height="9" fill="$hwBase"/><rect x="26" y="15" width="3" height="3" fill="$hwAccent"/>';
  } else if (headwear == 'bandana') {
    headwearMarkup =
        '<rect x="5" y="7" width="22" height="4" fill="$outline"/><rect x="6" y="8" width="20" height="3" fill="$hwBase"/><rect x="10" y="8" width="12" height="1" fill="$hwAccent"/><rect x="2" y="8" width="4" height="7" fill="$outline"/><rect x="3" y="9" width="2" height="5" fill="$hwShadow"/>';
  }

  var glassesMarkup = '';
  if (glasses == 'pixelShades') {
    glassesMarkup =
        '<rect x="6" y="13" width="20" height="5" fill="$outline"/><rect x="7" y="14" width="18" height="3" fill="$glLens"/><rect x="8" y="14" width="2" height="1" fill="$glGlint"/><rect x="10" y="15" width="2" height="1" fill="$glGlint"/><rect x="18" y="14" width="2" height="1" fill="$glGlint"/><rect x="20" y="15" width="2" height="1" fill="$glGlint"/>';
  } else if (glasses == 'retroRound') {
    glassesMarkup =
        '<rect x="8" y="12" width="6" height="1" fill="$outline"/><rect x="7" y="13" width="8" height="5" fill="$outline"/><rect x="8" y="18" width="6" height="1" fill="$outline"/><rect x="9" y="13" width="4" height="1" fill="${avatarHex(avatarWhite)}" opacity="0.35"/><rect x="8" y="14" width="6" height="3" fill="${avatarHex(avatarWhite)}" opacity="0.35"/><rect x="9" y="17" width="4" height="1" fill="${avatarHex(avatarWhite)}" opacity="0.35"/><rect x="9" y="14" width="1" height="2" fill="${avatarHex(avatarWhite)}"/><rect x="18" y="12" width="6" height="1" fill="$outline"/><rect x="17" y="13" width="8" height="5" fill="$outline"/><rect x="18" y="18" width="6" height="1" fill="$outline"/><rect x="19" y="13" width="4" height="1" fill="${avatarHex(avatarWhite)}" opacity="0.35"/><rect x="18" y="14" width="6" height="3" fill="${avatarHex(avatarWhite)}" opacity="0.35"/><rect x="19" y="17" width="4" height="1" fill="${avatarHex(avatarWhite)}" opacity="0.35"/><rect x="19" y="14" width="1" height="2" fill="${avatarHex(avatarWhite)}"/><rect x="14" y="14" width="4" height="2" fill="$outline"/>';
  } else if (glasses == 'vrVisor') {
    glassesMarkup =
        '<rect x="5" y="13" width="22" height="5" fill="$outline"/><rect x="6" y="14" width="20" height="3" fill="${avatarHex(avatarVisorDark)}"/><rect x="7" y="14" width="18" height="2" fill="${avatarHex(avatarVisorBlue)}"/><rect x="8" y="14" width="3" height="1" fill="${avatarHex(avatarVisorGlare)}"/>';
  }

  var auraMarkup = '';
  if (aura == 'sparkles') {
    auraMarkup =
        '<g fill="${avatarHex(avatarWhite)}" opacity="0.9"><rect x="3" y="6" width="1" height="2"/><rect x="2" y="7" width="3" height="1"/><rect x="28" y="5" width="1" height="2"/><rect x="27" y="6" width="3" height="1"/><rect x="4" y="24" width="1" height="2"/><rect x="3" y="25" width="3" height="1"/><rect x="27" y="23" width="1" height="2"/><rect x="26" y="24" width="3" height="1"/></g>';
  }

  final bg =
      backgroundPalettes[config.background.name] ?? backgroundPalettes['none']!;
  final bgColor =
      config.bgColor != null &&
          config.bgColor!.isNotEmpty &&
          config.bgColor != 'transparent'
      ? config.bgColor!
      : avatarHex(bg.base);
  final bgMarkup = '<rect width="32" height="32" fill="$bgColor"/>';
  return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32" width="200" height="200" shape-rendering="crispEdges" style="image-rendering:pixelated;">$bgMarkup$shirtMarkup$headMarkup$browsMarkup$leftEyeMarkup$rightEyeMarkup$mouthMarkup$hairFrontMarkup$facialHairMarkup$headwearMarkup$accentMarkup$glassesMarkup$auraMarkup</svg>';
}

String avatarHex(Color color) {
  if (color.a == 0) return 'transparent';
  return '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';
}
