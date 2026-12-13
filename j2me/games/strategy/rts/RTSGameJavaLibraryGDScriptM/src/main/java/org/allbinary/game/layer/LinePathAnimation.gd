# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name LinePathAnimation
extends JObject

const jinterfaces_LinePathAnimation = " "
const jclassname_LinePathAnimation = "org.allbinary.game.layer.LinePathAnimation"
static var instance = null
static func jget_instance():
    jclinit_LinePathAnimation()
    return instance
static func jset_instance(value):
    jclinit_LinePathAnimation()
    instance = value
    return value

static var jclinitstate_LinePathAnimation = false
static func jclinit_LinePathAnimation():
    if jclinitstate_LinePathAnimation:
        return
    jclinitstate_LinePathAnimation = true
    instance = LinePathAnimation.new().jinit_LinePathAnimation_0()

func jfields_LinePathAnimation():
    return self

func jinit_LinePathAnimation_0():
    jclinit_LinePathAnimation()
    super.jinit_JObject_0()
    self.jfields_LinePathAnimation()
    return self

static func getInstance_0():
    jclinit_LinePathAnimation()
    return LinePathAnimation.instance

func paint_4(graphics, point, nextPoint, tiledLayer):
    graphics.drawLine_4(nextPoint.getX_0(), nextPoint.getY_0(), point.getX_0(), point.getY_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

