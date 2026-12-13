# Generated Code Do Not Modify
# package views.admin.storefront
class_name StoreFrontComponent
extends HttpStoreComponentView

const jinterfaces_StoreFrontComponent = " "
const jclassname_StoreFrontComponent = "views.admin.storefront.StoreFrontComponent"
var logUtil = null
var newStoreFrontInterface = null

func jfields_StoreFrontComponent():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreFrontComponent_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_StoreFrontComponent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.newStoreFrontInterface = StoreFront.new().jinit_StoreFront_1(getPageContext_0().getRequest_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (self.newStoreFrontInterface.getName_0() == null):
        self.newStoreFrontInterface.setName_1(getWeblisketSession_0().getStoreName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func view_0():
    while true:
        var jreturnN67578 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67578
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

