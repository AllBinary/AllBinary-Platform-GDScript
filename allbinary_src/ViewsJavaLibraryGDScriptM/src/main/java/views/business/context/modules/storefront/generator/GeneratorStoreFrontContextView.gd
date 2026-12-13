# Generated Code Do Not Modify
# package views.business.context.modules.storefront.generator
class_name GeneratorStoreFrontContextView
extends HttpStoreComponentView

const jinterfaces_GeneratorStoreFrontContextView = " "
const jclassname_GeneratorStoreFrontContextView = "views.business.context.modules.storefront.generator.GeneratorStoreFrontContextView"
var logUtil = null

func jfields_GeneratorStoreFrontContextView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GeneratorStoreFrontContextView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_GeneratorStoreFrontContextView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func view_1(group):
    var result = TransformsGeneratorUtil.getInstance_0().generateComponentsFromObjectConfig_3(self.abeClientInformation, getTransformInfoInterface_0(), group)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPEXTRAOUTPUT):
        return result
    else:
        return StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func view_0():
    while true:
        var jreturnN67792 = view_1(TransformInfosData.getInstance_0().ALL)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67792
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

