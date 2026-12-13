# Generated Code Do Not Modify
# package taghelpers
class_name ViewHelper
extends JObject

const jinterfaces_ViewHelper = " TransformInterface "
const jclassname_ViewHelper = "taghelpers.ViewHelper"
var logUtil = null
var commonStrings = null
var abeClientInformation = null
var componentInterface = null
var NO_TYPE = 0

func jfields_ViewHelper():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.abeClientInformation = ServiceClientInformationInterfaceFactory.getInstance_0()
    return self

func jinit_ViewHelper_2(hashMap, pageContext):
    super.jinit_JObject_0()
    self.jfields_ViewHelper()
    self.componentInterface = TransformFactory.getInstance_0().getInstance_3(self.abeClientInformation, hashMap, pageContext)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getTypeId_0():
    return self.NO_TYPE

func view_0():
    while true:
        var jreturnN68360 = self.componentInterface.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68360
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to View: "
        if (self.componentInterface != null):
            error = (J.jstrs(error) + J.jstr(J.d_getClass_0(self.componentInterface).getName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            error = (J.jstrs(error) + J.jstr("Unknown"))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func toXmlDoc_0():
    while true:
        JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Hmm: ") + J.jstr(self.componentInterface.getTransformDocumentInterface_0().getDoc_0()))))
        break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var error = "Failed to View: "
        if (self.componentInterface != null):
            error = (J.jstrs(error) + J.jstr(J.d_getClass_0(self.componentInterface).getName_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        else:
            error = (J.jstrs(error) + J.jstr("Unknown"))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLTAGSERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func getViewObject_0():
    return self.componentInterface

func getTransformInfoInterface_0():
    return self.componentInterface.getTransformInfoInterface_0()

func getTransformDocumentInterface_0():
    return J.jnil()

func setTransformDocumentInterface_1(viewDocumentInterface):
    return

