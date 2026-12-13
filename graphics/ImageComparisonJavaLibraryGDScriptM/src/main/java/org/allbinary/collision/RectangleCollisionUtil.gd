# Generated Code Do Not Modify
# package org.allbinary.collision
class_name RectangleCollisionUtil
extends JObject

const jinterfaces_RectangleCollisionUtil = " "
const jclassname_RectangleCollisionUtil = "org.allbinary.collision.RectangleCollisionUtil"

func jfields_RectangleCollisionUtil():
    return self

func jinit_RectangleCollisionUtil_0():
    super.jinit_JObject_0()
    self.jfields_RectangleCollisionUtil()
    pass
    return self

static func isCollision_2_Rectangle_GPoint(rectangle, point):
    if ((((point.getX_0() > ((((int(rectangle.x + rectangle.getWidth_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))) or (point.getY_0() > ((((int(rectangle.y + rectangle.getHeight_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))) or (point.getX_0() < rectangle.x)) or (point.getY_0() < rectangle.y)):
        return false
    else:
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false

static func isCollision_2_Rectangle_Rectangle(rectangle1, rectangle2):
    return RectangleCollisionUtil.isCollision_8(rectangle1.x, rectangle1.y, (((int(rectangle1.x + rectangle1.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(rectangle1.y + rectangle1.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), rectangle2.x, rectangle2.y, (((int(rectangle2.x + rectangle2.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(rectangle2.y + rectangle2.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

static func isCollision_8(rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2):
    if ((((rect2X1 >= rectX2) or (rect2Y1 >= rectY2)) or (rect2X2 <= rectX1)) or (rect2Y2 <= rectY1)):
        return false
    else:
        return true

