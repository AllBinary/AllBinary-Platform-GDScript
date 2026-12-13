# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name LayerUtil
extends JObject

const jinterfaces_LayerUtil = " "
const jclassname_LayerUtil = "org.allbinary.game.layer.LayerUtil"
static var HASHTABLE = "Hashtable: "
static func jget_HASHTABLE():
    return HASHTABLE
static func jset_HASHTABLE(value):
    HASHTABLE = value
    return value

func jfields_LayerUtil():
    return self

func jinit_LayerUtil_0():
    super.jinit_JObject_0()
    self.jfields_LayerUtil()
    return self

static func toString_4(hashtable, x, y, z):
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var positionStrings = PositionStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(LayerUtil.HASHTABLE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(StringUtil.getInstance_0().toString_1(hashtable))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(positionStrings.X_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(x)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(positionStrings.Y_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(y)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonSeps.SPACE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(positionStrings.Z_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(z)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

