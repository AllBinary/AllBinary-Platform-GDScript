# Generated Code Do Not Modify
# package views.business.context
class_name RootContextView
extends HttpStoreComponentView

const jinterfaces_RootContextView = " TransformTemplateInterface "
const jclassname_RootContextView = "views.business.context.RootContextView"
var logUtil = null

func jfields_RootContextView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_RootContextView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_RootContextView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, "RootContextView()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func view_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(getTransformInfoInterface_0().getName_0())), self, "view()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var viewName = getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var componentInterface = TransformFactory.getInstance_0().getInstance_3(self.abeClientInformation, viewName, getTransformInfoInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68155 = componentInterface.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68155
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

func getName_0():
    while true:
        var objectConfig = NoTemplateTransformInfoObjectConfig.new().jinit_NoTemplateTransformInfoObjectConfig_2(getTransformInfoInterface_0(), getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var componentsVector = objectConfig.getTransforms_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (componentsVector.size_0() == 0):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Template View Not Set - No Components"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (componentsVector.size_0() > 1):
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("To Many Root Template Views: ") + J.jstr(componentsVector.size_0()))))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoInterface = componentsVector.get_1(0)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var viewName = transformInfoInterface.getName_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Root Template With View Name: ") + J.jstrs(viewName)), self, "getName()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if StringValidationUtil.getInstance_0().isEmpty_1(viewName):
            JThrowable.jraise(Exception.new().jinit_Exception_1("Template View Not Set - No View Name"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        return viewName
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "getName()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

