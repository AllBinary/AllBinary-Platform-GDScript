# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
class_name HitPointGameObject
extends MeteredGameObject

const jinterfaces_HitPointGameObject = " HitPointGameObjectInterface "
const jclassname_HitPointGameObject = "org.allbinary.input.automation.module.game.HitPointGameObject"
var damaged = false
var closeDeath = false
var HP_LABEL = "HP: "
var IS_DAMAGED_LABEL = "isDamaged: "
var IS_CLOSE_DEATH_LABEL = "isCloseDeath: "

func jfields_HitPointGameObject():
    return self

func jinit_HitPointGameObject_4(bufferedImage, minX, maxX, y):
    super.jinit_MeteredGameObject_4(bufferedImage, minX, maxX, y)
    self.jfields_HitPointGameObject()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (J.d_doubleValue_0(getRatios_0()[(((int(J.jlen(bufferedImage) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) < 1.0):
        setDamaged_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        setDamaged_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (J.d_doubleValue_0(getRatios_0()[(((int(J.jlen(bufferedImage) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) > 0.25):
        self.closeDeath = false
    else:
        self.closeDeath = true
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isMoreThan_1(aFloat):
    if (J.d_doubleValue_0(getRatios_0()[(((int(J.jlen(getRatios_0()) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)]) > aFloat):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isCloseDeath_0():
    return self.closeDeath

func setCloseDeath_1(closeDeath):
    self.closeDeath = closeDeath

func isDamaged_0():
    return self.damaged

func setDamaged_1(damaged):
    self.damaged = damaged

func toString_0():
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.HP_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(super.toString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.IS_DAMAGED_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isDamaged_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.IS_CLOSE_DEATH_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isCloseDeath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

