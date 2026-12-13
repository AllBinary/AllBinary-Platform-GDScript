# Generated Code Do Not Modify
# package views.business.context.modules.storefront.generator
class_name PreviewGeneratorStoreFrontContextView
extends GeneratorStoreFrontContextView

const jinterfaces_PreviewGeneratorStoreFrontContextView = " "
const jclassname_PreviewGeneratorStoreFrontContextView = "views.business.context.modules.storefront.generator.PreviewGeneratorStoreFrontContextView"
var logUtil = null

func jfields_PreviewGeneratorStoreFrontContextView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_PreviewGeneratorStoreFrontContextView_1(transformInfoInterface):
    super.jinit_GeneratorStoreFrontContextView_1(transformInfoInterface)
    self.jfields_PreviewGeneratorStoreFrontContextView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func view_0():
    while true:
        var httpTransformInfoInterface = getTransformInfoInterface_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        httpTransformInfoInterface.getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().PARTIAL, (J.jstrs(CommonSeps.getInstance_0().SPACE) + J.jstr(TransformInfosData.getInstance_0().PREVIEW)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67561 = view_1(TransformInfosData.getInstance_0().PREVIEW)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67561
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

