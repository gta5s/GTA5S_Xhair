/**
 * GTA5Shair 1.2.6
 * ReShade GTA5Shair Shader Overlay
 *
 *  Copyright 2026 GTA5Shair by KAYC
 */

#include "Reshade.fxh"

#define CATEGORY_GENERAL "General"
#define CATEGORY_GTA5SHAIR_COMPOSITE "Composite GTA5Shair"
#define CATEGORY_GTA5SHAIR_CROSS "[Cross] GTA5Shair"
#define CATEGORY_GTA5SHAIR_CIRCLE "[Circle] GTA5Shair"

#define MAX_CROSS_OUTLINE_THICKNESS 10
#define MAX_CIRCLE_OUTLINE_THICKNESS 10.0

#if !defined(__RESHADE__) || __RESHADE__ < 40001
  #define UI_TYPE_SLIDER "drag"
#else
  #define UI_TYPE_SLIDER "slider"
#endif

/**
 * General Settings
 */

uniform int OffsetX <
  ui_category = CATEGORY_GENERAL;
  ui_type = "drag";
  ui_min = -(BUFFER_WIDTH / 2); ui_max = (BUFFER_WIDTH / 2);
  ui_label = "X Axis Shift";
  ui_tooltip = "Offsets the GTA5Shair horizontally from the center of the screen.";
> = 0;

uniform int OffsetY <
  ui_category = CATEGORY_GENERAL;
  ui_type = "drag";
  ui_min = -(BUFFER_HEIGHT / 2); ui_max = (BUFFER_HEIGHT / 2);
  ui_label = "Y Axis Shift";
  ui_tooltip = "Offsets the GTA5Shair vertically from the center of the screen.";
> = 0;

uniform int GTA5ShairType <
  ui_category = CATEGORY_GENERAL;
  ui_type = "combo";
  ui_items = "Cross\0Circle\0";
  ui_label = "GTA5Shair Type";
> = 0;

uniform float GTA5ShairOpacity <
  ui_category = CATEGORY_GENERAL;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0.0; ui_max = 1.0;
  ui_label = "GTA5Shair Opacity";
> = 1.0;

uniform int HideOnRMB <
  ui_category = CATEGORY_GENERAL;
  ui_type = "combo";
  ui_items = "Hold\0Toggle\0Disabled\0";
  ui_label = "Hide on RMB";
  ui_tooltip = "Controls whether the GTA5Shair should be hidden when clicking the right mouse button.";
> = 0;

/**
 * Composite GTA5Shair Settings
 */

uniform int DotType <
  ui_category = CATEGORY_GTA5SHAIR_COMPOSITE;
  ui_type = "combo";
  ui_items = "Circle\0Square\0Disabled\0";
  ui_label = "Use Dot";
  ui_tooltip = "Controls whether a dot should be rendered **on top** of the selected GTA5Shair.";
> = 2;

uniform float3 DotColor <
  ui_category = CATEGORY_GTA5SHAIR_COMPOSITE;
  ui_type = "color";
  ui_label = "Dot Color";
> = float3(0.0, 1.0, 0.0);

uniform int DotSize <
  ui_category = CATEGORY_GTA5SHAIR_COMPOSITE;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 1; ui_max = 30;
  ui_label = "Dot Size";
> = 1;

uniform float DotOpacity <
  ui_category = CATEGORY_GTA5SHAIR_COMPOSITE;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0.0; ui_max = 1.0;
  ui_label = "Dot Opacity";
> = 1.0;

/**
 * Cross GTA5Shair Settings
 */

uniform float3 CrossColor <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_type = "color";
  ui_label = "Color";
> = float3(0.0, 1.0, 0.0);

uniform int CrossLength <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 1; ui_max = 100;
  ui_label = "Length";
> = 6;

uniform int CrossThickness <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0; ui_max = 10;
  ui_label = "Thickness";
> = 1;

uniform int CrossGap <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0; ui_max = 10;
  ui_label = "Gap";
> = 3;

/**
 * Cross GTA5Shair Outline Settings
 */

uniform bool CrossOutlineEnabled <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_label = "Enable Outline";
> = 1;

uniform bool CrossOutlineGlowEnabled <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_label = "Enable Outline Glow";
> = true;

uniform float3 CrossOutlineColor <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_type = "color";
  ui_label = "Outline Color";
> = float3(0.0, 0.0, 0.0);

uniform float CrossOutlineOpacity <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0.0; ui_max = 1.0;
  ui_label = "Outline Opacity";
> = 1.0;

uniform int f_crossOutlineSharpness <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0; ui_max = (MAX_CROSS_OUTLINE_THICKNESS);
  ui_step = 1;
  ui_label = "Outline Sharpness";
  ui_tooltip = "Controls how many pixels should be rendered at 100% opaque around the GTA5Shair (recommended: 1 or 0).";
> = 1;
#define CrossOutlineSharpness (max(f_crossOutlineSharpness, 0))

uniform int f_crossOutlineGlow <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0; ui_max = MAX_CROSS_OUTLINE_THICKNESS;
  ui_step = 1;
  ui_label = "Outline Glow";
  ui_tooltip = "Controls how many outline glow pixels should be rendered around the sharp outline.";
> = 2;
#define CrossOutlineGlow (max(f_crossOutlineGlow, 0))

uniform float CrossOutlineGlowOpacity <
  ui_category = CATEGORY_GTA5SHAIR_CROSS;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0.0; ui_max = 1.0;
  ui_step = 0.005;
  ui_label = "Outline Glow Opacity";
> = 0.15;

/**
 * Circle GTA5Shair Settings
 */

uniform float3 CircleColor <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = "color";
  ui_label = "Color";
> = float3(0.0, 1.0, 0.0);

uniform float CircleThickness <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = "drag";
  ui_min = 0.0; ui_max = 20.0;
  ui_label = "Thickness";
> = 2.0;

uniform float CircleGapRadius <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0.0; ui_max = 20.0;
  ui_label = "Gap Radius";
> = 4.0;

/**
 * Circle GTA5Shair Outline Settings
 */

uniform bool CircleOutlineEnabled <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_label = "Enable Outline";
> = 1;

uniform bool CircleOutlineGlowEnabled <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_label = "Enable Outline Glow";
> = true;

uniform float3 CircleOutlineColor <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = "color";
  ui_label = "Outline Color";
> = float3(0.0, 0.0, 0.0);

uniform float CircleOutlineOpacity <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = UI_TYPE_SLIDER;
  ui_min = 0.0; ui_max = 1.0;
  ui_label = "Outline Opacity";
> = 1.0;

uniform float f_circleOuterOutlineSharpness <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = "drag";
  ui_min = 0; ui_max = MAX_CIRCLE_OUTLINE_THICKNESS;
  ui_step = 0.01;
  ui_label = "Outer Outline Sharpness";
  ui_tooltip = "Controls how many outline pixels (outside of the circle)\nshould be rendered as 100% opaque.";
> = 1.0;
#define CircleOuterOutlineSharpness (min(max(f_circleOuterOutlineSharpness, 0), CircleOuterOutlineGlow))

uniform float f_circleOuterOutlineGlow <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = "drag";
  ui_min = 0.0; ui_max = MAX_CIRCLE_OUTLINE_THICKNESS;
  ui_step = 0.01;
  ui_label = "Outer Outline Glow";
  ui_tooltip = "Controls how many outline glow pixels (outside of the circle)\nshould be rendered around the sharp outline.";
> = 2.0;
#define CircleOuterOutlineGlow (max(f_circleOuterOutlineGlow, 0))

uniform float CircleOuterOutlineGlowOpacity <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = "drag";
  ui_min = 0.0; ui_max = 1.0;
  ui_step = 0.005;
  ui_label = "Outer Outline Glow Opacity";
> = 0.15;

uniform float f_circleInnerOutlineSharpness <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = "drag";
  ui_min = 0; ui_max = MAX_CIRCLE_OUTLINE_THICKNESS;
  ui_step = 0.01;
  ui_label = "Inner Outline Sharpness";
  ui_tooltip = "Controls how many outline pixels (inside of the circle)\nshould be rendered as 100% opaque.";
> = 1.0;
#define CircleInnerOutlineSharpness (min(max(f_circleInnerOutlineSharpness, 0), CircleInnerOutlineGlow))

uniform float f_circleInnerOutlineGlow <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = "drag";
  ui_min = 0.0; ui_max = MAX_CIRCLE_OUTLINE_THICKNESS;
  ui_step = 0.01;
  ui_label = "Inner Outline Glow";
  ui_tooltip = "Controls how many outline glow pixels (inside of the circle)\nshould be rendered around the sharp outline.";
> = 2.0;
#define CircleInnerOutlineGlow (max(f_circleInnerOutlineGlow, 0))

uniform float CircleInnerOutlineGlowOpacity <
  ui_category = CATEGORY_GTA5SHAIR_CIRCLE;
  ui_type = "drag";
  ui_min = 0.0; ui_max = 1.0;
  ui_step = 0.005;
  ui_label = "Inner Outline Glow Opacity";
> = 0.15;

/**
 * RMB States
 */

uniform bool rightMouseDown <
  source = "mousebutton";
  keycode = 1;
  toggle = false;
>;

uniform bool rightMouseToggle <
  source = "mousebutton";
  keycode = 1;
  mode = "toggle";
  toggle = false;
>;

/**
 * Helpers
 */

#define BareCrossLength (CrossLength + CrossGap)

#define EULER (0.57721566490153286061)

#define CROSS_OUTLINE_GLOW_RADIAL(intensity) (lerp(0.0, CrossOutlineGlowOpacity, intensity))
// http://cubic-bezier.com/#.06,1.2,0,.9
#define CROSS_OUTLINE_GLOW_BEZIER_CUBIC_PRESET_1(intensity) (cubicBezier(float2(.06, 1.2), float2(0, .9), intensity))

#ifndef CROSS_OUTLINE_GLOW_CURVE
  #define CROSS_OUTLINE_GLOW_CURVE CROSS_OUTLINE_GLOW_BEZIER_CUBIC_PRESET_1
#endif

#define CROSS_OUTLINE_GLOW(intensity) (CrossOutlineGlowEnabled ? saturate(CROSS_OUTLINE_GLOW_CURVE(intensity) * CrossOutlineGlowOpacity) : 0.0)

#define CIRCLE_OUTER_OUTLINE_GLOW(intensity) (CircleOutlineGlowEnabled ? lerp(CircleOuterOutlineGlowOpacity, 0.0, intensity) : 0.0)
#define CIRCLE_INNER_OUTLINE_GLOW(intensity) (CircleOutlineGlowEnabled ? lerp(CircleInnerOutlineGlowOpacity, 0.0, intensity) : 0.0)

float2 cubicBezier(float2 p1, float2 p2, float i) {
  float x = pow(1 - i, 3) * 0 +
    3 * i * pow(1 - i, 2) * p1.x +
    3 * pow(i, 2) * (1 - i) * p2.x +
    pow(i, 3) * 1;
  float y = pow(1 - i, 3) * 0 +
    3 * i * pow(1 - i, 2) * p1.y +
    3 * pow(i, 2) * (1 - i) * p2.y +
    pow(i, 3) * 1;
  return float2(x, y);
}

#define invertSaturate(x) (1.0 - saturate((x)))
#define manhattanDistance(p1, p2) (abs(p1.x - p2.x) + abs(p1.y - p2.y))

#ifdef __DEBUG__
uniform int random1 < source = "random"; min = 0; max = 255; >;
uniform int random2 < source = "random"; min = 0; max = 255; >;
uniform int random3 < source = "random"; min = 0; max = 255; >;
#endif

/*
 * GTA5Shair Shader
 */

void drawCircleGTA5Shair(float distCenter, out float4 draw, inout float drawOpacity) {
  draw = float4(CircleColor, 1.0);
  drawOpacity = GTA5ShairOpacity;

  bool isGTA5ShairPixel = int(round(
    max(CircleThickness - abs(distCenter - (CircleGapRadius + CircleThickness / 2.0)), 0) / CircleThickness
  )) == 1;

  if (!isGTA5ShairPixel) {
    drawOpacity = 0;
  }

  if (CircleOutlineEnabled && !isGTA5ShairPixel) {

    float bareCrosshairInnerRadius = CircleGapRadius;
    float bareCrosshairOuterRadius = CircleGapRadius + CircleThickness;

    float outerOutlineFullRadius = bareCrosshairOuterRadius + CircleOuterOutlineGlow;
    float outerOutlineSharpRadius = bareCrosshairOuterRadius + CircleOuterOutlineSharpness;

    float innerOutlineFullRadius = bareCrosshairInnerRadius - CircleInnerOutlineGlow;
    float innerOutlineSharpRadius = bareCrosshairInnerRadius - CircleInnerOutlineSharpness;

    draw = float4(CircleOutlineColor, 1.0);

    if (distCenter < outerOutlineFullRadius && distCenter > CircleGapRadius) {
      float glowIntensity = invertSaturate((outerOutlineFullRadius - distCenter) / (CircleOuterOutlineGlow - CircleOuterOutlineSharpness));
      drawOpacity = distCenter < outerOutlineSharpRadius
        ? CircleOutlineOpacity * GTA5ShairOpacity
        : CIRCLE_OUTER_OUTLINE_GLOW(glowIntensity) * GTA5ShairOpacity;
    } else if (distCenter > innerOutlineFullRadius && distCenter < bareCrosshairInnerRadius) {
      float glowIntensity = saturate((innerOutlineFullRadius - distCenter) / (CircleInnerOutlineGlow - CircleInnerOutlineSharpness));
      drawOpacity = distCenter > innerOutlineSharpRadius
        ? CircleOutlineOpacity * GTA5ShairOpacity
        : CIRCLE_INNER_OUTLINE_GLOW(glowIntensity) * GTA5ShairOpacity;
    }
  }
}

void drawCrossGTA5Shair(int distX, int distY, out float4 draw, inout float drawOpacity) {
  draw = float4(CrossColor, 1.0);
  drawOpacity = GTA5ShairOpacity;

  if (distX < distY) { // Vertical pixel

    bool isGTA5ShairPixel = int(round(min(
      max((CrossThickness * 2.0) - distX, 0) / max(CrossThickness * 2.0, 1),
      max(BareCrossLength - distY, 0)
    ))) == 1;

    // Check if we should (not) render a GTA5Shair pixel
    if (distY < CrossGap || !isGTA5ShairPixel) {
      drawOpacity = 0;
    }
    // Check if we should render an outline pixel
    if (CrossOutlineEnabled && !isGTA5ShairPixel && distY >= CrossGap) {

      // Pixel distance from the bare GTA5Shair (w/o the outline)
      int bareCrossDistX = distX - CrossThickness;
      int bareCrossDistY = distY - BareCrossLength;

      // Pixel distance from the sharp outline
      int sharpOutlineDistX = bareCrossDistX - CrossOutlineSharpness;
      int sharpOutlineDistY = bareCrossDistY - CrossOutlineSharpness;

      draw = float4(CrossOutlineColor, 1.0);

      #ifdef __DEBUG__
      if (sharpOutlineDistX == 0 && sharpOutlineDistY == 0) {
        draw = float4(random1/255.0, random2/255.0, random3/255.0, 1);
        return draw;
      }
      #endif

      float2 relativePos = float2(max(bareCrossDistX, 0), max(bareCrossDistY, 0));
      float dist = distance(relativePos, float2(0, 0));
      if (dist < CrossOutlineSharpness) {
        drawOpacity = GTA5ShairOpacity;
      } else if (dist < (CrossOutlineSharpness + CrossOutlineGlow)) {
        float glowIntensity = saturate(1.0 - ((dist - CrossOutlineSharpness) / float(CrossOutlineGlow)));
        drawOpacity = CROSS_OUTLINE_GLOW(glowIntensity) * GTA5ShairOpacity;
      }

      drawOpacity *= CrossOutlineOpacity * GTA5ShairOpacity;
    }

  } else { // Horizontal pixel

    bool isGTA5ShairPixel = int(round(min(
      max((CrossThickness * 2.0) - distY, 0) / max(CrossThickness * 2.0, 1),
      max(BareCrossLength - distX, 0)
    ))) == 1;

    // Check if we should (not) render a GTA5Shair pixel
    if (distX < CrossGap || !isGTA5ShairPixel) {
      drawOpacity = 0;
    }

    // Check if we should render an outline pixel
    if (CrossOutlineEnabled && !isGTA5ShairPixel && distX >= CrossGap) {

      // Pixel distance from the bare GTA5Shair (w/o the outline)
      int bareCrossDistX = distX - BareCrossLength;
      int bareCrossDistY = distY - CrossThickness;

      // Pixel distance from the sharp outline
      int sharpOutlineDistX = bareCrossDistX - CrossOutlineSharpness;
      int sharpOutlineDistY = bareCrossDistY - CrossOutlineSharpness;

      draw = float4(CrossOutlineColor, 1.0);

      #ifdef __DEBUG__
      if (sharpOutlineDistX == 0 && sharpOutlineDistY == 0) {
        draw = float4(random1/255.0, random2/255.0, random3/255.0, 1);
        return draw;
      }
      #endif

      float2 relativePos = float2(max(bareCrossDistX, 0), max(bareCrossDistY, 0));
      float dist = distance(relativePos, float2(0, 0));
      if (dist < CrossOutlineSharpness) {
        drawOpacity = GTA5ShairOpacity;
      } else if (dist < (CrossOutlineSharpness + CrossOutlineGlow)) {
        float glowIntensity = saturate(1.0 - ((dist - CrossOutlineSharpness) / float(CrossOutlineGlow)));
        drawOpacity = CROSS_OUTLINE_GLOW(glowIntensity) * GTA5ShairOpacity;
      }

      drawOpacity *= CrossOutlineOpacity * GTA5ShairOpacity;
    }

  }
}

float4 PS_GTA5Shair(float4 pos : SV_Position, float2 texcoord : TEXCOORD) : SV_Target {
  float4 drawBackground = tex2D(ReShade::BackBuffer, texcoord);

  // Skip rendering if disabled
  if (GTA5ShairType == 2) {
    return drawBackground;
  }

  // Don't render if RMB hiding is activated
  if (HideOnRMB == 0 && rightMouseDown || HideOnRMB == 1 && rightMouseToggle) {
    return drawBackground;
  }

  float2 center = float2((BUFFER_WIDTH / 2) + OffsetX, (BUFFER_HEIGHT / 2) + OffsetY);

  int distX = abs(center.x - pos.x);
  int distY = abs(center.y - pos.y);
  float distCenter = distance(center, pos);

  float4 draw;
  float drawOpacity = 0;

  // Circle
  if (GTA5ShairType == 1) {
    drawCircleGTA5Shair(distCenter, draw, drawOpacity);
  // Cross
  } else if (GTA5ShairType == 0) {
    drawCrossGTA5Shair(distX, distY, draw, drawOpacity);
  }

  if (
    // Dot: Circle
    (DotType == 0 && distCenter <= DotSize) ||
    // Dot: Square
    (DotType == 1 && distX <= (DotSize - 1) && distY <= (DotSize - 1))
  ) {
    draw = float4(DotColor, 1.0);
    drawOpacity = DotOpacity;
  }

  return lerp(drawBackground, draw, drawOpacity);
}

technique GTA5Shair < ui_label = "GTA5Shair"; > {
  pass HudPass {
    VertexShader = PostProcessVS;
    PixelShader = PS_GTA5Shair;
  }
}