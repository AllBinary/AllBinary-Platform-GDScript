# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory
class_name StoreFrontInventoryStatistics
extends JObject

const jinterfaces_StoreFrontInventoryStatistics = " StoreFrontInventoryStatisticsInterface "
const jclassname_StoreFrontInventoryStatistics = "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatistics"
var totalNumberOfItems = 0
var totalInventorySaleValueMoney = null

func jfields_StoreFrontInventoryStatistics():
    return self

func jinit_StoreFrontInventoryStatistics_1(storeFrontInterface):
    super.jinit_JObject_0()
    self.jfields_StoreFrontInventoryStatistics()
    self.totalInventorySaleValueMoney = Money.new().jinit_Money_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var inventoryEntityInterface = InventoryEntityFactory.getInstance_0().getInventoryEntityInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var itemVector = inventoryEntityInterface.getItems_1(storeFrontInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = itemVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            var itemInterface = itemVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var numberInStock = J.d_intValue_0(Integer.valueOf_1(itemInterface.getNumber_0()))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.totalNumberOfItems = (self.totalNumberOfItems + numberInStock)
            var itemPriceMoney = itemInterface.getPrice_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            itemPriceMoney.multiply_1(numberInStock)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.totalInventorySaleValueMoney.add_1(J.d_toString_0(itemPriceMoney))
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getNumber_0():
    return self.totalNumberOfItems

func getTotal_0():
    return self.totalInventorySaleValueMoney

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StoreFrontInventoryStatisticsData.getInstance_0().NUMBEROFITEMS, J.d_toString_0(getNumber_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(StoreFrontInventoryStatisticsData.getInstance_0().TOTALVALUE, J.d_toString_0(getTotal_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toVector_0():
    return J.jnil()

func getKey_0():
    return J.jnil()

