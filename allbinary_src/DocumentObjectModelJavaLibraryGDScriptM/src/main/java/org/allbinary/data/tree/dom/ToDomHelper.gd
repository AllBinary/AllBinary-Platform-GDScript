# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name ToDomHelper
extends JObject

const jinterfaces_ToDomHelper = " "
const jclassname_ToDomHelper = "org.allbinary.data.tree.dom.ToDomHelper"

func jfields_ToDomHelper():
    return self

func jinit_ToDomHelper_0():
    super.jinit_JObject_0()
    self.jfields_ToDomHelper()
    pass
    return self

static func convertNull_1(value):
    if (value == null):
        value = StringUtil.getInstance_0().NULL_STRING
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return value

