# Generated Code Do Not Modify
# package org.allbinary.data.tree.dom
class_name BasicErrorNodeUtil
extends JObject

const jinterfaces_BasicErrorNodeUtil = " "
const jclassname_BasicErrorNodeUtil = "org.allbinary.data.tree.dom.BasicErrorNodeUtil"

func jfields_BasicErrorNodeUtil():
    return self

func jinit_BasicErrorNodeUtil_0():
    super.jinit_JObject_0()
    self.jfields_BasicErrorNodeUtil()
    pass
    return self

static func get_2(document, errorText):
    while true:
        var node = document.createElement_1(ErrorData.getInstance_0().NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, ErrorData.getInstance_0().TEXT, errorText))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        JThrowable.jraise(Exception.new().jinit_Exception_1("Error Node Creation Failure"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

