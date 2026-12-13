# Generated Code Do Not Modify
# package org.allbinary.game.combat.damage
class_name AnimationDamageFloaters
extends DamageFloaters

const jinterfaces_AnimationDamageFloaters = " "
const jclassname_AnimationDamageFloaters = "org.allbinary.game.combat.damage.AnimationDamageFloaters"
var logUtil = null
var layerInterface = null
var animationInterfaceArray = null
var circularIndexUtil = null
var dx = 0
var dy = 0

func jfields_AnimationDamageFloaters():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AnimationDamageFloaters_4(layerInterface, animationInterfaceArray, dx, dy):
    super.jinit_DamageFloaters_0()
    self.jfields_AnimationDamageFloaters()
    self.animationInterfaceArray = animationInterfaceArray
    if true:
        var index = (((int(J.jlen(self.animationInterfaceArray) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            self.animationInterfaceArray[index].setFrame_1((((int(self.animationInterfaceArray[index].getSize_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.layerInterface = layerInterface
    self.circularIndexUtil = CircularIndexUtil.createInstance_1(J.jlen(self.animationInterfaceArray))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.dx = dx
    self.dy = dy
    return self

func add_1(damage):
    var i = self.circularIndexUtil.getIndex_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.animationInterfaceArray[i].setFrame_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.circularIndexUtil.next_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func paint_1(graphics):
    while true:
        var viewPosition = self.layerInterface.getViewPosition_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var x = viewPosition.getX_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var y = viewPosition.getY_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(self.animationInterfaceArray)):
                var animationInterface = self.animationInterfaceArray[index]
                if (animationInterface.getFrame_0() < (((int(animationInterface.getAnimationSize_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
                    var delta = (((int(animationInterface.getFrame_0() * 20) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    animationInterface.paintXY_3(graphics, (((int(x + self.dx) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int((((int(y - delta) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) + self.dy) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    animationInterface.nextFrame_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var canvasStrings = CanvasStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, canvasStrings.PAINT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

