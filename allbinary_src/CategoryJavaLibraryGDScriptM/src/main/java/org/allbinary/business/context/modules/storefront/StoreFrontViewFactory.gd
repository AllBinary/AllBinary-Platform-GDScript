# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
class_name StoreFrontViewFactory
extends JObject

const jinterfaces_StoreFrontViewFactory = " "
const jclassname_StoreFrontViewFactory = "org.allbinary.business.context.modules.storefront.StoreFrontViewFactory"
var logUtil = null

func jfields_StoreFrontViewFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreFrontViewFactory_0():
    super.jinit_JObject_0()
    self.jfields_StoreFrontViewFactory()
    pass
    return self

static func getInstance_1(storeName):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var storeFronts = StoreFrontsEntityFactory.getInstance_0().getStoreFrontsEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67690 = StoreFrontView.new().jinit_StoreFrontView_1(storeFronts.getStoreFrontInterface_1(storeName))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67690
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().FACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "StoreFrontFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

