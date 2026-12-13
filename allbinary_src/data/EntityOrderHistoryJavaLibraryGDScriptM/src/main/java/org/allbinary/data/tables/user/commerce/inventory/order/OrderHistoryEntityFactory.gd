# Generated Code Do Not Modify
# package org.allbinary.data.tables.user.commerce.inventory.order
class_name OrderHistoryEntityFactory
extends JObject

const jinterfaces_OrderHistoryEntityFactory = " "
const jclassname_OrderHistoryEntityFactory = "org.allbinary.data.tables.user.commerce.inventory.order.OrderHistoryEntityFactory"

func jfields_OrderHistoryEntityFactory():
    return self

func jinit_OrderHistoryEntityFactory_0():
    super.jinit_JObject_0()
    self.jfields_OrderHistoryEntityFactory()
    pass
    return self

static func getInstance_0():
    var logUtil = LogUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var jreturnN67474 = OrderHistoryEntity.new().jinit_OrderHistoryEntity_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67474
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR):
            logUtil.put_4(commonStrings.EXCEPTION, "OrderHistoryEntityFactory", commonStrings.GET_INSTANCE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

