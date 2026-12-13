# Generated Code Do Not Modify
# package org.allbinary.animation.caption
class_name CaptionAnimation
extends JAnimation

const jinterfaces_CaptionAnimation = " "
const jclassname_CaptionAnimation = "org.allbinary.animation.caption.CaptionAnimation"
var animationInterface = null
var overlayAnimationInterface = null
var captionDx = 0
var captionDy = 0
var dx = 0
var dy = 0

func jfields_CaptionAnimation():
    return self

func jinit_CaptionAnimation_6(animationInterface, overlayAnimationInterface, captionDx, captionDy, dx, dy):
    super.jinit_JAnimation_0()
    self.jfields_CaptionAnimation()
    self.animationInterface = animationInterface
    self.overlayAnimationInterface = overlayAnimationInterface
    self.captionDx = captionDx
    self.captionDy = captionDy
    self.dx = dx
    self.dy = dy
    return self

func nextFrame_0():
    pass

func paintXY_3(graphics, x, y):
    self.animationInterface.paintXY_3(graphics, (((int(x + self.captionDx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.captionDy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.overlayAnimationInterface.paintXY_3(graphics, (((int((((int(x + self.captionDx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.captionDy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreedXYZ_4(graphics, x, y, z):
    self.animationInterface.paintThreedXYZ_4(graphics, (((int(x + self.captionDx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + self.captionDy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), z)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.overlayAnimationInterface.paintThreedXYZ_4(graphics, (((int((((int(x + self.captionDx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y + self.captionDy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), z)
    if JThrowable.any_pending and JThrowable.pending != null: return

