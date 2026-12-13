# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
class_name OrderHistoryFactory
extends JObject

const jinterfaces_OrderHistoryFactory = " "
const jclassname_OrderHistoryFactory = "org.allbinary.business.user.commerce.inventory.order.OrderHistoryFactory"
var logUtil = null

func jfields_OrderHistoryFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_OrderHistoryFactory_0():
    super.jinit_JObject_0()
    self.jfields_OrderHistoryFactory()
    pass
    return self

static func getInstance_1(id):
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var orderHistoryEntityInterface = OrderHistoryEntity.new().jinit_OrderHistoryEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67616 = orderHistoryEntityInterface.getOrder_1(id)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67616
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().FACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "OrderHistoryFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

