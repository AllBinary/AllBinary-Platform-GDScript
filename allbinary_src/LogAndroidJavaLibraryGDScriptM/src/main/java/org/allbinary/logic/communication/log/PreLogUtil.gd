# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name PreLogUtil
extends JObject

const jinterfaces_PreLogUtil = " "
const jclassname_PreLogUtil = "org.allbinary.logic.communication.log.PreLogUtil"
static var LABEL = "org.allbinary"
static func jget_LABEL():
    return LABEL
static func jset_LABEL(value):
    LABEL = value
    return value

func jfields_PreLogUtil():
    return self

func jinit_PreLogUtil_0():
    super.jinit_JObject_0()
    self.jfields_PreLogUtil()
    pass
    return self

static func put_3(specialMessage, anyType, functionName):
    PreLogUtil.putOE_4(specialMessage, anyType, functionName, NullUtil.getInstance_0().NULL_OBJECT)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func putOE_4(specialMessage, anyType, functionName, exception):
    var className = PreLogUtil.LABEL
    var actualClassName = J.d_getClass_0(anyType).getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (actualClassName != null):
        className = actualClassName
    var message = LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception)
    if JThrowable.any_pending and JThrowable.pending != null: return
    android.util.Log.i_2(PreLogUtil.LABEL, message)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func putS_3(specialMessage, className, functionName):
    PreLogUtil.putSE_4(specialMessage, className, functionName, NullUtil.getInstance_0().NULL_OBJECT)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func putSE_4(specialMessage, className, functionName, exception):
    var message = LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception)
    if JThrowable.any_pending and JThrowable.pending != null: return
    android.util.Log.i_2(className, message)
    if JThrowable.any_pending and JThrowable.pending != null: return

