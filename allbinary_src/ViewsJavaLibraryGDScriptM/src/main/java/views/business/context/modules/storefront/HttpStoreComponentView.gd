# Generated Code Do Not Modify
# package views.business.context.modules.storefront
class_name HttpStoreComponentView
extends HttpComponentView

const jinterfaces_HttpStoreComponentView = " "
const jclassname_HttpStoreComponentView = "views.business.context.modules.storefront.HttpStoreComponentView"
var logUtil = null
var commonStrings = null

func jfields_HttpStoreComponentView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_HttpStoreComponentView_1(transformInfoInterface):
    super.jinit_HttpComponentView_1(transformInfoInterface)
    self.jfields_HttpStoreComponentView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("View Name: ") + J.jstrs(transformInfoInterface.getName_0())), self, self.commonStrings.CONSTRUCTOR)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTransformDocumentInterface_1(TransformStoreDocumentFactory.getInstance_2(getPageContext_0(), getWeblisketSession_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func view_0():
    while true:
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
            self.logUtil.putF_3(self.commonStrings.START, self, "view")
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        toXmlDoc_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var success = XmlDocumentHelper.toString_1(getDoc_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var result = StoreTransformer.new().jinit_StoreTransformer_2(self.abeClientInformation, getTransformInfoInterface_0()).translate_1(success)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return result
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEWERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

