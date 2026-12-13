# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name AllBinaryAdjustedHTMLImageRotationAnimation
extends AllBinaryHTMLImageRotationAnimation

const jinterfaces_AllBinaryAdjustedHTMLImageRotationAnimation = " "
const jclassname_AllBinaryAdjustedHTMLImageRotationAnimation = "org.allbinary.animation.image.AllBinaryAdjustedHTMLImageRotationAnimation"
var dx = 0
var dy = 0

func jfields_AllBinaryAdjustedHTMLImageRotationAnimation():
    return self

func jinit_AllBinaryAdjustedHTMLImageRotationAnimation_7(originalImage, image, angleInfo, totalAngle, dx, dy, animationBehavior):
    super.jinit_AllBinaryHTMLImageRotationAnimation_5(originalImage, image, angleInfo, totalAngle, animationBehavior)
    self.jfields_AllBinaryAdjustedHTMLImageRotationAnimation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_2(dx, dy)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_2(dx, dy):
    self.dx = dx
    self.dy = dy

func setDx_1(dx):
    self.dx = dx

func getDx_0():
    return self.dx

func setDy_1(dy):
    self.dy = dy

func getDy_0():
    return self.dy

func paintXY_3(graphics, x, y):
    super.paintXY_3(graphics, (((int(x + self.dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

