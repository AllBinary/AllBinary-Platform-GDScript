# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history
class_name StoreFrontOrdersHistoryStatistics
extends JObject

const jinterfaces_StoreFrontOrdersHistoryStatistics = " StoreFrontOrdersHistoryStatisticsInterface "
const jclassname_StoreFrontOrdersHistoryStatistics = "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatistics"
var numberOfOrdersLong = null
var subTotalMoney = null
var shippingCostMoney = null
var taxesMoney = null
var totalMoney = null

func jfields_StoreFrontOrdersHistoryStatistics():
    return self

func jinit_StoreFrontOrdersHistoryStatistics_1(storeFrontInterface):
    super.jinit_JObject_0()
    self.jfields_StoreFrontOrdersHistoryStatistics()
    self.subTotalMoney = Money.new().jinit_Money_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.shippingCostMoney = Money.new().jinit_Money_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.taxesMoney = Money.new().jinit_Money_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.totalMoney = Money.new().jinit_Money_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var orderHistoryEntityInterface = OrderHistoryEntityFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var orderHistoryInterfaceVector = orderHistoryEntityInterface.getStoreOrders_1(storeFrontInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var numberOfOrders = 0
    var orderHistoryInterface = null
    var size = orderHistoryInterfaceVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            orderHistoryInterface = orderHistoryInterfaceVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            numberOfOrders = (numberOfOrders + 1)
            self.subTotalMoney.add_1(orderHistoryInterface.getSubTotal_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.shippingCostMoney.add_1(orderHistoryInterface.getShippingCost_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.taxesMoney.add_1(orderHistoryInterface.getTaxes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.totalMoney.add_1(orderHistoryInterface.getTotal_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.numberOfOrdersLong = numberOfOrders
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getNumberOfOrders_0():
    return self.numberOfOrdersLong

func getSubTotal_0():
    return self.subTotalMoney

func getShippingCost_0():
    return self.shippingCostMoney

func getTaxes_0():
    return self.taxesMoney

func getTotal_0():
    return self.totalMoney

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontOrdersHistoryStatisticsData = StoreFrontOrdersHistoryStatisticsData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(storeFrontOrdersHistoryStatisticsData.NUMBEROFORDERS, J.d_toString_0(getNumberOfOrders_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(storeFrontOrdersHistoryStatisticsData.SUBTOTAL, J.d_toString_0(getSubTotal_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(storeFrontOrdersHistoryStatisticsData.SHIPPINGCOST, J.d_toString_0(getShippingCost_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(storeFrontOrdersHistoryStatisticsData.TAXES, J.d_toString_0(getTaxes_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(storeFrontOrdersHistoryStatisticsData.TOTAL, J.d_toString_0(getTotal_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toVector_0():
    return J.jnil()

func getKey_0():
    return J.jnil()

