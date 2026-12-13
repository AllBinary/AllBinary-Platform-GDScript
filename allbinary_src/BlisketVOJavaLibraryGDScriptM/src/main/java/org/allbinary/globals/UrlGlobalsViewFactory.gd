# Generated Code Do Not Modify
# package org.allbinary.globals
class_name UrlGlobalsViewFactory
extends JObject

const jinterfaces_UrlGlobalsViewFactory = " "
const jclassname_UrlGlobalsViewFactory = "org.allbinary.globals.UrlGlobalsViewFactory"

func jfields_UrlGlobalsViewFactory():
    return self

func jinit_UrlGlobalsViewFactory_0():
    super.jinit_JObject_0()
    self.jfields_UrlGlobalsViewFactory()
    pass
    return self

static func getInstance_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67484 = UrlGlobalsView.new().jinit_UrlGlobalsView_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67484
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().FACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "GlobalsViewFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

