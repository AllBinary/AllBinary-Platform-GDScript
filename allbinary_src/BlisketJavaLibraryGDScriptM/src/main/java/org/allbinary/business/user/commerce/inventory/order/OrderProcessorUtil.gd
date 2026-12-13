# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.order
class_name OrderProcessorUtil
extends JObject

const jinterfaces_OrderProcessorUtil = " "
const jclassname_OrderProcessorUtil = "org.allbinary.business.user.commerce.inventory.order.OrderProcessorUtil"
var ORDER_PROCESSED = "Order Processed"
static var instance = null
static func jget_instance():
    jclinit_OrderProcessorUtil()
    return instance
static func jset_instance(value):
    jclinit_OrderProcessorUtil()
    instance = value
    return value

static var jclinitstate_OrderProcessorUtil = false
static func jclinit_OrderProcessorUtil():
    if jclinitstate_OrderProcessorUtil:
        return
    jclinitstate_OrderProcessorUtil = true
    instance = OrderProcessorUtil.new().jinit_OrderProcessorUtil_0()

func jfields_OrderProcessorUtil():
    return self

func jinit_OrderProcessorUtil_0():
    jclinit_OrderProcessorUtil()
    super.jinit_JObject_0()
    self.jfields_OrderProcessorUtil()
    return self

static func getInstance_0():
    jclinit_OrderProcessorUtil()
    return OrderProcessorUtil.instance

func process_2(userName, order):
    var orderItems = OrderItemsEntity.new().jinit_OrderItemsEntity_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var orderHistory = OrderHistoryEntity.new().jinit_OrderHistoryEntity_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    order.setId_1(OrderIdGenerator.new().jinit_OrderIdGenerator_0().getNext_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    orderItems.insert_2(userName, order)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    orderHistory.insert_2(userName, order)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.ORDER_PROCESSED

