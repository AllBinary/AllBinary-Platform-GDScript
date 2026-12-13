# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name LinePathRelativeAnimation
extends LinePathAnimation

const jinterfaces_LinePathRelativeAnimation = " "
const jclassname_LinePathRelativeAnimation = "org.allbinary.game.layer.LinePathRelativeAnimation"
static var instanceC = null
static func jget_instanceC():
    jclinit_LinePathRelativeAnimation()
    return instanceC
static func jset_instanceC(value):
    jclinit_LinePathRelativeAnimation()
    instanceC = value
    return value

static var jclinitstate_LinePathRelativeAnimation = false
static func jclinit_LinePathRelativeAnimation():
    if jclinitstate_LinePathRelativeAnimation:
        return
    jclinitstate_LinePathRelativeAnimation = true
    instanceC = LinePathRelativeAnimation.new().jinit_LinePathRelativeAnimation_0()

func jfields_LinePathRelativeAnimation():
    return self

func jinit_LinePathRelativeAnimation_0():
    jclinit_LinePathRelativeAnimation()
    super.jinit_LinePathAnimation_0()
    self.jfields_LinePathRelativeAnimation()
    return self

static func getInstance_0():
    jclinit_LinePathRelativeAnimation()
    return LinePathRelativeAnimation.instanceC

func paint_4(graphics, point, nextPoint, tiledLayer):
    graphics.drawLine_4((((int(nextPoint.getX_0() - tiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(nextPoint.getY_0() - tiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(point.getX_0() - tiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(point.getY_0() - tiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

