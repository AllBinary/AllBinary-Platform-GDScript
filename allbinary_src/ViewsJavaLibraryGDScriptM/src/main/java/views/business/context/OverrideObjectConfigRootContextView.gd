# Generated Code Do Not Modify
# package views.business.context
class_name OverrideObjectConfigRootContextView
extends HttpStoreComponentView

const jinterfaces_OverrideObjectConfigRootContextView = " "
const jclassname_OverrideObjectConfigRootContextView = "views.business.context.OverrideObjectConfigRootContextView"
var logUtil = null

func jfields_OverrideObjectConfigRootContextView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OverrideObjectConfigRootContextView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_OverrideObjectConfigRootContextView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, "OverrideObjectRootContextView()")
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func view_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(getTransformInfoInterface_0().getName_0())), self, "view()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rootTransformInfoInterface = TransformInfoHttp.new().jinit_TransformInfoHttp_1(getTransformInfoInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(getTransformInfoInterface_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(CommonSeps.getInstance_0().SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var nameStart = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.s_indexOf_1(getTransformInfoInterface_0().getName_0(), GeneratorTransformInfoData.NAME) > 0):
            rootTransformInfoInterface.setName_1((J.jstrs(nameStart) + J.jstr(GeneratorTransformInfoData.NAME)))
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.s_indexOf_1(getTransformInfoInterface_0().getName_0(), RootTransformInfoData.NAME) > 0):
            rootTransformInfoInterface.setName_1((J.jstrs(nameStart) + J.jstr(RootTransformInfoData.NAME)))
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1("Override Currently Not Supported"))
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var overrideObjectConfigDocument = getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Retrieved OverrideObjectConfig: ") + J.jstrs(XmlDocumentHelper.toString_1(overrideObjectConfigDocument))), self, "view()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformFactory = TransformFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rootComponentInterface = transformFactory.getInstance_3(self.abeClientInformation, rootTransformInfoInterface.getName_0(), rootTransformInfoInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformTemplateInterface = rootComponentInterface
        var componentInterface = transformFactory.getInstance_3(self.abeClientInformation, transformTemplateInterface.getName_0(), rootComponentInterface.getTransformInfoInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var transformInfoObjectConfigInterface = TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_3(self.abeClientInformation, componentInterface.getTransformInfoInterface_0(), overrideObjectConfigDocument)
        if JThrowable.any_pending and JThrowable.pending != null: break
        componentInterface.getTransformInfoInterface_0().setObjectConfigInterface_1(transformInfoObjectConfigInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3((J.jstrs("Set OverrideObjectConfig: ") + J.jstrs(J.d_toString_0(componentInterface.getTransformInfoInterface_0().getObjectConfigInterface_0()))), self, "view()")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69199 = componentInterface.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69199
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

