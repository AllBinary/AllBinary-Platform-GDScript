# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game
class_name MagicGameObject
extends MeteredGameObject

const jinterfaces_MagicGameObject = " MagicGameObjectInterface "
const jclassname_MagicGameObject = "org.allbinary.input.automation.module.game.MagicGameObject"
var MP_LABEL = "MP:"

func jfields_MagicGameObject():
    return self

func jinit_MagicGameObject_4(bufferedImage, minX, maxX, y):
    super.jinit_MeteredGameObject_4(bufferedImage, minX, maxX, y)
    self.jfields_MagicGameObject()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.MP_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(super.toString_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

