# Generated Code Do Not Modify
# package views.compound
class_name CompoundComponentView
extends HttpStoreComponentView

const jinterfaces_CompoundComponentView = " "
const jclassname_CompoundComponentView = "views.compound.CompoundComponentView"
var logUtil = null

func jfields_CompoundComponentView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_CompoundComponentView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_CompoundComponentView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func view_0():
    while true:
        var success = XmlDocumentHelper.toString_1(getDoc_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = CompoundTransform.new().jinit_CompoundTransform_1(getTransformInfoInterface_0()).translate_1(success)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

