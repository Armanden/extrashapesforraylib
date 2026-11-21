//extra raylib shapes

#include <raylib.h>
#include <math.h>

#define EXTRASHAPES_DEG_TO_RAD 0.017453292519943295f
#define EXTRASHAPES_PI 3.14159265358979323846f

static inline float ExtraShapesClamp(float value, float minValue, float maxValue){
	return value < minValue ? minValue : (value > maxValue ? maxValue : value);
}

static inline Vector2 ExtraShapesRotate(Vector2 point, float rotation){
	float radians = rotation * EXTRASHAPES_DEG_TO_RAD;
	float c = cosf(radians);
	float s = sinf(radians);
	return (Vector2){ point.x * c - point.y * s, point.x * s + point.y * c };
}

static inline void DrawPolygonFan(Vector2 center, const Vector2 *points, int pointCount, Color color){
	if (pointCount < 3) return;
	for (int i = 0; i < pointCount; i++)
		DrawTriangle(center, points[i], points[(i + 1) % pointCount], color);
}

static inline void DrawRoundedRectangleFilled(Rectangle rec, float radius, int segments, Color color){
	radius = ExtraShapesClamp(radius, 0.0f, fminf(rec.width, rec.height) / 2.0f);
	if (radius <= 0.0f || segments <= 0){
		DrawRectangleRec(rec, color);
		return;
	}

	DrawRectangleRec((Rectangle){ rec.x + radius, rec.y, rec.width - radius * 2, rec.height }, color);
	DrawRectangleRec((Rectangle){ rec.x, rec.y + radius, rec.width, rec.height - radius * 2 }, color);
	DrawCircleSector((Vector2){ rec.x + radius, rec.y + radius }, radius, 180, 270, segments, color);
	DrawCircleSector((Vector2){ rec.x + rec.width - radius, rec.y + radius }, radius, 270, 360, segments, color);
	DrawCircleSector((Vector2){ rec.x + radius, rec.y + rec.height - radius }, radius, 90, 180, segments, color);
	DrawCircleSector((Vector2){ rec.x + rec.width - radius, rec.y + rec.height - radius }, radius, 0, 90, segments, color);
}

static inline void DrawStarFilled(Vector2 center, int points, float outerRadius, float innerRadius, float rotation, Color color){
	if (points < 3) return;

	int count = points * 2;
	Vector2 vertices[count];
	for (int i = 0; i < count; i++){
		float angle = (rotation + i * 180.0f / points) * EXTRASHAPES_DEG_TO_RAD;
		float radius = (i % 2 == 0) ? outerRadius : innerRadius;
		vertices[i] = (Vector2){ center.x + cosf(angle) * radius, center.y + sinf(angle) * radius };
	}
	DrawPolygonFan(center, vertices, count, color);
}

static inline void DrawTrapezoidFilled(Vector2 center, float topWidth, float bottomWidth, float height, Color color){
	Vector2 topLeft = { center.x - topWidth / 2, center.y - height / 2 };
	Vector2 topRight = { center.x + topWidth / 2, center.y - height / 2 };
	Vector2 bottomRight = { center.x + bottomWidth / 2, center.y + height / 2 };
	Vector2 bottomLeft = { center.x - bottomWidth / 2, center.y + height / 2 };

	DrawTriangle(topLeft, topRight, bottomRight, color);
	DrawTriangle(topLeft, bottomRight, bottomLeft, color);
}

static inline void DrawParallelogramFilled(Vector2 center, float width, float height, float skew, Color color){
	Vector2 bottomLeft = { center.x - width / 2 - skew / 2, center.y + height / 2 };
	Vector2 bottomRight = { center.x + width / 2 - skew / 2, center.y + height / 2 };
	Vector2 topRight = { center.x + width / 2 + skew / 2, center.y - height / 2 };
	Vector2 topLeft = { center.x - width / 2 + skew / 2, center.y - height / 2 };

	DrawTriangle(topLeft, topRight, bottomRight, color);
	DrawTriangle(topLeft, bottomRight, bottomLeft, color);
}

static inline void DrawCrossFilled(Vector2 center, float length, float thickness, float rotation, Color color){
	float l = length / 2;
	float t = thickness / 2;
	Vector2 local[12] = {
		{ -t, -l }, { t, -l }, { t, -t }, { l, -t },
		{ l, t }, { t, t }, { t, l }, { -t, l },
		{ -t, t }, { -l, t }, { -l, -t }, { -t, -t }
	};
	Vector2 vertices[12];
	for (int i = 0; i < 12; i++){
		Vector2 rotated = ExtraShapesRotate(local[i], rotation);
		vertices[i] = (Vector2){ center.x + rotated.x, center.y + rotated.y };
	}
	DrawPolygonFan(center, vertices, 12, color);
}

static inline Vector2 ExtraShapesBezierPoint(Vector2 start, Vector2 control, Vector2 end, float t){
	float u = 1 - t;
	return (Vector2){
		u * u * start.x + 2 * u * t * control.x + t * t * end.x,
		u * u * start.y + 2 * u * t * control.y + t * t * end.y
	};
}

static inline Vector2 ExtraShapesBezierTangent(Vector2 start, Vector2 control, Vector2 end, float t){
	return (Vector2){
		2 * (1 - t) * (control.x - start.x) + 2 * t * (end.x - control.x),
		2 * (1 - t) * (control.y - start.y) + 2 * t * (end.y - control.y)
	};
}

static inline void DrawCurvedRibbonFilled(Vector2 start, Vector2 end, float thickness, float bend, int segments, Color color){
	if (segments < 1) return;

	float dx = end.x - start.x;
	float dy = end.y - start.y;
	float length = sqrtf(dx * dx + dy * dy);
	if (length <= 0.0f) return;

	Vector2 control = {
		(start.x + end.x) / 2 - dy / length * bend,
		(start.y + end.y) / 2 + dx / length * bend
	};
	float half = thickness / 2;

	for (int i = 0; i < segments; i++){
		float t0 = (float)i / segments;
		float t1 = (float)(i + 1) / segments;
		Vector2 p0 = ExtraShapesBezierPoint(start, control, end, t0);
		Vector2 p1 = ExtraShapesBezierPoint(start, control, end, t1);
		Vector2 d0 = ExtraShapesBezierTangent(start, control, end, t0);
		Vector2 d1 = ExtraShapesBezierTangent(start, control, end, t1);
		float l0 = sqrtf(d0.x * d0.x + d0.y * d0.y);
		float l1 = sqrtf(d1.x * d1.x + d1.y * d1.y);
		if (l0 <= 0.0f) l0 = 1.0f;
		if (l1 <= 0.0f) l1 = 1.0f;

		Vector2 n0 = { -d0.y / l0, d0.x / l0 };
		Vector2 n1 = { -d1.y / l1, d1.x / l1 };
		Vector2 a = { p0.x + n0.x * half, p0.y + n0.y * half };
		Vector2 b = { p0.x - n0.x * half, p0.y - n0.y * half };
		Vector2 c = { p1.x + n1.x * half, p1.y + n1.y * half };
		Vector2 d = { p1.x - n1.x * half, p1.y - n1.y * half };

		DrawTriangle(a, b, c, color);
		DrawTriangle(b, d, c, color);
	}
}

static inline void DrawMapPinFilled(Vector2 tip, float width, float height, int segments, Color color){
	if (segments < 1) return;

	float radius = width / 2;
	float distance = height - radius;
	if (distance < radius){
		radius = height / 2;
		distance = height - radius;
	}
	if (radius <= 0.0f || distance <= 0.0f) return;

	float angle = asinf(ExtraShapesClamp(radius / distance, -1.0f, 1.0f));
	float from = EXTRASHAPES_PI - angle;
	float to = 2 * EXTRASHAPES_PI + angle;
	Vector2 center = { tip.x, tip.y - distance };
	Vector2 first = { center.x + cosf(from) * radius, center.y + sinf(from) * radius };
	Vector2 previous = first;

	for (int i = 1; i <= segments; i++){
		float phi = from + (to - from) * ((float)i / segments);
		Vector2 current = { center.x + cosf(phi) * radius, center.y + sinf(phi) * radius };
		DrawTriangle(center, previous, current, color);
		previous = current;
	}
	DrawTriangle(center, previous, tip, color);
	DrawTriangle(center, tip, first, color);
}

static inline void DrawSpeechBubbleFilled(Rectangle body, Vector2 tailTip, float tailWidth, float roundness, int segments, Color color){
	DrawRoundedRectangleFilled(body, roundness, segments, color);

	tailWidth = ExtraShapesClamp(tailWidth, 0.0f, body.width);
	float half = tailWidth / 2;
	float baseY = (tailTip.y >= body.y + body.height / 2) ? body.y + body.height : body.y;
	float baseX = ExtraShapesClamp(tailTip.x, body.x + half, body.x + body.width - half);
	DrawTriangle(
		(Vector2){ baseX - half, baseY },
		(Vector2){ baseX + half, baseY },
		tailTip,
		color
	);
}

static inline void DrawLightningBoltFilled(Vector2 center, float width, float height, Color color){
	static const float u[7] = { 0.45f, 0.80f, 0.55f, 0.90f, 0.20f, 0.45f, 0.10f };
	static const float v[7] = { 0.00f, 0.00f, 0.40f, 0.40f, 1.00f, 0.55f, 0.55f };
	Vector2 vertices[7];
	for (int i = 0; i < 7; i++)
		vertices[i] = (Vector2){ center.x + (u[i] - 0.5f) * width, center.y + (v[i] - 0.5f) * height };
	DrawPolygonFan(center, vertices, 7, color);
}

static inline void DrawArrowFilled(Vector2 start, Vector2 end, float shaftThickness, float headLength, float headWidth, Color color){
	float dx = end.x - start.x;
	float dy = end.y - start.y;
	float length = sqrtf(dx * dx + dy * dy);
	if (length <= 0.0f) return;

	Vector2 dir = { dx / length, dy / length };
	Vector2 perp = { -dir.y, dir.x };
	float half = shaftThickness / 2;
	Vector2 base = { end.x - dir.x * headLength, end.y - dir.y * headLength };

	Vector2 a = { start.x + perp.x * half, start.y + perp.y * half };
	Vector2 b = { start.x - perp.x * half, start.y - perp.y * half };
	Vector2 c = { base.x + perp.x * half, base.y + perp.y * half };
	Vector2 d = { base.x - perp.x * half, base.y - perp.y * half };
	DrawTriangle(a, b, c, color);
	DrawTriangle(b, d, c, color);

	float headHalf = headWidth / 2;
	DrawTriangle(
		(Vector2){ base.x + perp.x * headHalf, base.y + perp.y * headHalf },
		(Vector2){ base.x - perp.x * headHalf, base.y - perp.y * headHalf },
		end,
		color
	);
}

void DrawCircleHollow(int centerX, int centerY, float radius, float border, Color color, Color backgroundcolor){
	DrawCircle(centerX, centerY, radius, color);
	DrawCircle(centerX, centerY, radius - border, backgroundcolor);

}

void DrawRectangleHollow(int posX, int posY, int width, int height, float border, Color color, Color backgroundcolor){
	DrawRectangle(posX, posY, width, height, color);
	DrawRectangle(posX + border, posY + border, width - border*2, height - border*2, backgroundcolor ); //100 + border, 100 + border, 200 - border*2, 150 - border*2, RAYWHITE

}

void DrawTriangleHollow(Vector2 v1, Vector2 v2, Vector2 v3, float border, Color color, Color backgroundcolor){
	
    float borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables = border /100;

    Vector2 center = {
        (v1.x + v2.x + v3.x) / 3,
        (v1.y + v2.y + v3.y) / 3
    };



	DrawTriangle(v1, v2, v3, color); 
    DrawTriangle(
    (Vector2){ center.x + (v1.x - center.x) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables,
               center.y + (v1.y - center.y) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables },

    (Vector2){ center.x + (v2.x - center.x) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables,
               center.y + (v2.y - center.y) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables },

    (Vector2){ center.x + (v3.x - center.x) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables,
               center.y + (v3.y - center.y) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables },

    backgroundcolor
	);
}

void DrawCircleVHollow(Vector2 center, float radius, float border, Color color, Color backgroundcolor){
	DrawCircleV(center, radius, color);
	DrawCircleV(center, radius - border, backgroundcolor);
}

void DrawCircleGradientHollow(Vector2 center, float radius, float border, Color inner, Color outer, Color backgroundcolor){
	DrawCircleGradient(center, radius, inner, outer);
	DrawCircleV(center, radius - border, backgroundcolor);
}

void DrawCircleSectorHollow(Vector2 center, float radius, float startAngle, float endAngle, int segments, float border, Color color, Color backgroundcolor){
	DrawCircleSector(center, radius, startAngle, endAngle, segments, color);
	DrawCircleSector(center, radius - border, startAngle, endAngle, segments, backgroundcolor);
}

void DrawCircleSectorLinesHollow(Vector2 center, float radius, float startAngle, float endAngle, int segments, float border, Color color, Color backgroundcolor){
	DrawCircleSectorLines(center, radius, startAngle, endAngle, segments, color);
	DrawCircleSectorLines(center, radius - border, startAngle, endAngle, segments, backgroundcolor);
}

void DrawCircleLinesHollow(int centerX, int centerY, float radius, float border, Color color, Color backgroundcolor){
	DrawCircleLines(centerX, centerY, radius, color);
	DrawCircleLines(centerX, centerY, radius - border, backgroundcolor);
}

void DrawCircleLinesVHollow(Vector2 center, float radius, float border, Color color, Color backgroundcolor){
	DrawCircleLinesV(center, radius, color);
	DrawCircleLinesV(center, radius - border, backgroundcolor);
}

void DrawEllipseHollow(int centerX, int centerY, float radiusH, float radiusV, float border, Color color, Color backgroundcolor){
	DrawEllipse(centerX, centerY, radiusH, radiusV, color);
	DrawEllipse(centerX, centerY, radiusH - border, radiusV - border, backgroundcolor);
}

void DrawEllipseVHollow(Vector2 center, float radiusH, float radiusV, float border, Color color, Color backgroundcolor){
	DrawEllipseV(center, radiusH, radiusV, color);
	DrawEllipseV(center, radiusH - border, radiusV - border, backgroundcolor);
}

void DrawEllipseLinesHollow(int centerX, int centerY, float radiusH, float radiusV, float border, Color color, Color backgroundcolor){
	DrawEllipseLines(centerX, centerY, radiusH, radiusV, color);
	DrawEllipseLines(centerX, centerY, radiusH - border, radiusV - border, backgroundcolor);
}

void DrawEllipseLinesVHollow(Vector2 center, float radiusH, float radiusV, float border, Color color, Color backgroundcolor){
	DrawEllipseLinesV(center, radiusH, radiusV, color);
	DrawEllipseLinesV(center, radiusH - border, radiusV - border, backgroundcolor);
}

void DrawRingHollow(Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, float border, Color color, Color backgroundcolor){
	DrawRing(center, innerRadius, outerRadius, startAngle, endAngle, segments, color);
	DrawRing(center, innerRadius + border, outerRadius - border, startAngle, endAngle, segments, backgroundcolor);
}

void DrawRingLinesHollow(Vector2 center, float innerRadius, float outerRadius, float startAngle, float endAngle, int segments, float border, Color color, Color backgroundcolor){
	DrawRingLines(center, innerRadius, outerRadius, startAngle, endAngle, segments, color);
	DrawRingLines(center, innerRadius + border, outerRadius - border, startAngle, endAngle, segments, backgroundcolor);
}

void DrawRectangleVHollow(Vector2 position, Vector2 size, float border, Color color, Color backgroundcolor){
	DrawRectangleV(position, size, color);
	DrawRectangleV(
		(Vector2){ position.x + border, position.y + border },
		(Vector2){ size.x - border*2, size.y - border*2 },
		backgroundcolor
	);
}

void DrawRectangleRecHollow(Rectangle rec, float border, Color color, Color backgroundcolor){
	DrawRectangleRec(rec, color);
	DrawRectangleRec(
		(Rectangle){ rec.x + border, rec.y + border, rec.width - border*2, rec.height - border*2 },
		backgroundcolor
	);
}

void DrawRectangleProHollow(Rectangle rec, Vector2 origin, float rotation, float border, Color color, Color backgroundcolor){
	DrawRectanglePro(rec, origin, rotation, color);
	DrawRectanglePro(
		(Rectangle){ rec.x + border, rec.y + border, rec.width - border*2, rec.height - border*2 },
		(Vector2){ origin.x - border, origin.y - border },
		rotation,
		backgroundcolor
	);
}

void DrawRectangleGradientVHollow(int posX, int posY, int width, int height, float border, Color top, Color bottom, Color backgroundcolor){
	DrawRectangleGradientV(posX, posY, width, height, top, bottom);
	DrawRectangleRec(
		(Rectangle){ posX + border, posY + border, width - border*2, height - border*2 },
		backgroundcolor
	);
}

void DrawRectangleGradientHHollow(int posX, int posY, int width, int height, float border, Color left, Color right, Color backgroundcolor){
	DrawRectangleGradientH(posX, posY, width, height, left, right);
	DrawRectangleRec(
		(Rectangle){ posX + border, posY + border, width - border*2, height - border*2 },
		backgroundcolor
	);
}

void DrawRectangleGradientExHollow(Rectangle rec, float border, Color topLeft, Color bottomLeft, Color bottomRight, Color topRight, Color backgroundcolor){
	DrawRectangleGradientEx(rec, topLeft, bottomLeft, bottomRight, topRight);
	DrawRectangleRec(
		(Rectangle){ rec.x + border, rec.y + border, rec.width - border*2, rec.height - border*2 },
		backgroundcolor
	);
}

void DrawRectangleLinesHollow(int posX, int posY, int width, int height, float border, Color color, Color backgroundcolor){
	DrawRectangleLines(posX, posY, width, height, color);
	DrawRectangleLines(
		(int)(posX + border),
		(int)(posY + border),
		(int)(width - border*2),
		(int)(height - border*2),
		backgroundcolor
	);
}

void DrawRectangleLinesExHollow(Rectangle rec, float lineThick, float border, Color color, Color backgroundcolor){
	DrawRectangleLinesEx(rec, lineThick, color);
	DrawRectangleLinesEx(
		(Rectangle){ rec.x + border, rec.y + border, rec.width - border*2, rec.height - border*2 },
		lineThick,
		backgroundcolor
	);
}

void DrawRectangleRoundedHollow(Rectangle rec, float roundness, int segments, float border, Color color, Color backgroundcolor){
	DrawRectangleRounded(rec, roundness, segments, color);
	DrawRectangleRounded(
		(Rectangle){ rec.x + border, rec.y + border, rec.width - border*2, rec.height - border*2 },
		roundness,
		segments,
		backgroundcolor
	);
}

void DrawRectangleRoundedLinesHollow(Rectangle rec, float roundness, int segments, float border, Color color, Color backgroundcolor){
	DrawRectangleRoundedLines(rec, roundness, segments, color);
	DrawRectangleRoundedLines(
		(Rectangle){ rec.x + border, rec.y + border, rec.width - border*2, rec.height - border*2 },
		roundness,
		segments,
		backgroundcolor
	);
}

void DrawRectangleRoundedLinesExHollow(Rectangle rec, float roundness, int segments, float lineThick, float border, Color color, Color backgroundcolor){
	DrawRectangleRoundedLinesEx(rec, roundness, segments, lineThick, color);
	DrawRectangleRoundedLinesEx(
		(Rectangle){ rec.x + border, rec.y + border, rec.width - border*2, rec.height - border*2 },
		roundness,
		segments,
		lineThick,
		backgroundcolor
	);
}

void DrawTriangleLinesHollow(Vector2 v1, Vector2 v2, Vector2 v3, float border, Color color, Color backgroundcolor){
	float borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables = border /100;

	Vector2 center = {
		(v1.x + v2.x + v3.x) / 3,
		(v1.y + v2.y + v3.y) / 3
	};

	DrawTriangleLines(v1, v2, v3, color);
	DrawTriangleLines(
		(Vector2){ center.x + (v1.x - center.x) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables,
				   center.y + (v1.y - center.y) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables },
		(Vector2){ center.x + (v2.x - center.x) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables,
				   center.y + (v2.y - center.y) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables },
		(Vector2){ center.x + (v3.x - center.x) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables,
				   center.y + (v3.y - center.y) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables },
		backgroundcolor
	);
}

void DrawTriangleFanHollow(const Vector2 *points, int pointCount, float border, Color color, Color backgroundcolor){
	if (pointCount < 3) return;

	float borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables = border /100;
	Vector2 center = points[0];
	Vector2 innerPoints[pointCount];

	for (int i = 0; i < pointCount; i++){
		innerPoints[i] = (Vector2){
			center.x + (points[i].x - center.x) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables,
			center.y + (points[i].y - center.y) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables
		};
	}

	DrawTriangleFan(points, pointCount, color);
	DrawTriangleFan(innerPoints, pointCount, backgroundcolor);
}

void DrawTriangleStripHollow(const Vector2 *points, int pointCount, float border, Color color, Color backgroundcolor){
	if (pointCount < 3) return;

	float borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables = border /100;
	Vector2 center = { 0, 0 };
	Vector2 innerPoints[pointCount];

	for (int i = 0; i < pointCount; i++){
		center.x += points[i].x;
		center.y += points[i].y;
	}
	center.x /= pointCount;
	center.y /= pointCount;

	for (int i = 0; i < pointCount; i++){
		innerPoints[i] = (Vector2){
			center.x + (points[i].x - center.x) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables,
			center.y + (points[i].y - center.y) * borderforsakeofgodandallthatisgreatihatethislanguageasicannotasignvariables
		};
	}

	DrawTriangleStrip(points, pointCount, color);
	DrawTriangleStrip(innerPoints, pointCount, backgroundcolor);
}

void DrawPolyHollow(Vector2 center, int sides, float radius, float rotation, float border, Color color, Color backgroundcolor){
	DrawPoly(center, sides, radius, rotation, color);
	DrawPoly(center, sides, radius - border, rotation, backgroundcolor);
}

void DrawPolyLinesHollow(Vector2 center, int sides, float radius, float rotation, float border, Color color, Color backgroundcolor){
	DrawPolyLines(center, sides, radius, rotation, color);
	DrawPolyLines(center, sides, radius - border, rotation, backgroundcolor);
}

void DrawPolyLinesExHollow(Vector2 center, int sides, float radius, float rotation, float lineThick, float border, Color color, Color backgroundcolor){
	DrawPolyLinesEx(center, sides, radius, rotation, lineThick, color);
	DrawPolyLinesEx(center, sides, radius - border, rotation, lineThick, backgroundcolor);
}

void DrawRoundedRectangle(Rectangle rec, float radius, int segments, Color color){
	DrawRoundedRectangleFilled(rec, radius, segments, color);
}

void DrawRoundedRectangleHollow(Rectangle rec, float radius, int segments, float border, Color color, Color backgroundcolor){
	DrawRoundedRectangleFilled(rec, radius, segments, color);
	DrawRoundedRectangleFilled(
		(Rectangle){ rec.x + border, rec.y + border, rec.width - border * 2, rec.height - border * 2 },
		radius - border,
		segments,
		backgroundcolor
	);
}

void DrawStar(Vector2 center, int points, float outerRadius, float innerRadius, float rotation, Color color){
	DrawStarFilled(center, points, outerRadius, innerRadius, rotation, color);
}

void DrawStarHollow(Vector2 center, int points, float outerRadius, float innerRadius, float rotation, float border, Color color, Color backgroundcolor){
	DrawStarFilled(center, points, outerRadius, innerRadius, rotation, color);
	DrawStarFilled(
		center,
		points,
		outerRadius - border,
		innerRadius - border,
		rotation,
		backgroundcolor
	);
}

void DrawTrapezoid(Vector2 center, float topWidth, float bottomWidth, float height, Color color){
	DrawTrapezoidFilled(center, topWidth, bottomWidth, height, color);
}

void DrawTrapezoidHollow(Vector2 center, float topWidth, float bottomWidth, float height, float border, Color color, Color backgroundcolor){
	DrawTrapezoidFilled(center, topWidth, bottomWidth, height, color);
	DrawTrapezoidFilled(
		center,
		topWidth - border * 2,
		bottomWidth - border * 2,
		height - border * 2,
		backgroundcolor
	);
}

void DrawParallelogram(Vector2 center, float width, float height, float skew, Color color){
	DrawParallelogramFilled(center, width, height, skew, color);
}

void DrawParallelogramHollow(Vector2 center, float width, float height, float skew, float border, Color color, Color backgroundcolor){
	DrawParallelogramFilled(center, width, height, skew, color);

	float innerWidth = width - border * 2;
	float innerSkew = width > 0.0f ? skew * (innerWidth / width) : skew;
	DrawParallelogramFilled(
		center,
		innerWidth,
		height - border * 2,
		innerSkew,
		backgroundcolor
	);
}

void DrawCross(Vector2 center, float length, float thickness, float rotation, Color color){
	DrawCrossFilled(center, length, thickness, rotation, color);
}

void DrawCrossHollow(Vector2 center, float length, float thickness, float rotation, float border, Color color, Color backgroundcolor){
	DrawCrossFilled(center, length, thickness, rotation, color);
	DrawCrossFilled(center, length - border * 2, thickness - border * 2, rotation, backgroundcolor);
}

void DrawCurvedRibbon(Vector2 start, Vector2 end, float thickness, float bend, int segments, Color color){
	DrawCurvedRibbonFilled(start, end, thickness, bend, segments, color);
}

void DrawCurvedRibbonHollow(Vector2 start, Vector2 end, float thickness, float bend, int segments, float border, Color color, Color backgroundcolor){
	DrawCurvedRibbonFilled(start, end, thickness, bend, segments, color);
	DrawCurvedRibbonFilled(start, end, thickness - border * 2, bend, segments, backgroundcolor);
}

void DrawMapPin(Vector2 tip, float width, float height, int segments, Color color){
	DrawMapPinFilled(tip, width, height, segments, color);
}

void DrawMapPinHollow(Vector2 tip, float width, float height, int segments, float border, Color color, Color backgroundcolor){
	DrawMapPinFilled(tip, width, height, segments, color);
	DrawMapPinFilled(
		(Vector2){ tip.x, tip.y - border },
		width - border * 2,
		height - border * 2,
		segments,
		backgroundcolor
	);
}

void DrawSpeechBubble(Rectangle body, Vector2 tailTip, float tailWidth, float roundness, int segments, Color color){
	DrawSpeechBubbleFilled(body, tailTip, tailWidth, roundness, segments, color);
}

void DrawSpeechBubbleHollow(Rectangle body, Vector2 tailTip, float tailWidth, float roundness, int segments, float border, Color color, Color backgroundcolor){
	DrawSpeechBubbleFilled(body, tailTip, tailWidth, roundness, segments, color);

	Vector2 bodyCenter = { body.x + body.width / 2, body.y + body.height / 2 };
	float dx = bodyCenter.x - tailTip.x;
	float dy = bodyCenter.y - tailTip.y;
	float length = sqrtf(dx * dx + dy * dy);
	Vector2 innerTip = tailTip;
	if (length > 0.0f){
		innerTip = (Vector2){ tailTip.x + dx / length * border, tailTip.y + dy / length * border };
	}

	DrawSpeechBubbleFilled(
		(Rectangle){ body.x + border, body.y + border, body.width - border * 2, body.height - border * 2 },
		innerTip,
		tailWidth - border * 2,
		roundness - border,
		segments,
		backgroundcolor
	);
}

void DrawLightningBolt(Vector2 center, float width, float height, Color color){
	DrawLightningBoltFilled(center, width, height, color);
}

void DrawLightningBoltHollow(Vector2 center, float width, float height, float border, Color color, Color backgroundcolor){
	DrawLightningBoltFilled(center, width, height, color);
	DrawLightningBoltFilled(center, width - border * 2, height - border * 2, backgroundcolor);
}

void DrawArrow(Vector2 start, Vector2 end, float shaftThickness, float headLength, float headWidth, Color color){
	DrawArrowFilled(start, end, shaftThickness, headLength, headWidth, color);
}

void DrawArrowHollow(Vector2 start, Vector2 end, float shaftThickness, float headLength, float headWidth, float border, Color color, Color backgroundcolor){
	DrawArrowFilled(start, end, shaftThickness, headLength, headWidth, color);

	float dx = end.x - start.x;
	float dy = end.y - start.y;
	float length = sqrtf(dx * dx + dy * dy);
	if (length <= 0.0f) return;

	Vector2 dir = { dx / length, dy / length };
	Vector2 innerStart = { start.x + dir.x * border, start.y + dir.y * border };
	Vector2 innerEnd = { end.x - dir.x * border, end.y - dir.y * border };
	DrawArrowFilled(
		innerStart,
		innerEnd,
		shaftThickness - border * 2,
		headLength - border,
		headWidth - border * 2,
		backgroundcolor
	);
}

void DrawBurst(Vector2 center, float innerRadius, float outerRadius, int spikes, float rotation, Color color){
	DrawStarFilled(center, spikes, outerRadius, innerRadius, rotation, color);
}

void DrawBurstHollow(Vector2 center, float innerRadius, float outerRadius, int spikes, float rotation, float border, Color color, Color backgroundcolor){
	DrawStarFilled(center, spikes, outerRadius, innerRadius, rotation, color);
	DrawStarFilled(center, spikes, outerRadius - border, innerRadius - border, rotation, backgroundcolor);
}
