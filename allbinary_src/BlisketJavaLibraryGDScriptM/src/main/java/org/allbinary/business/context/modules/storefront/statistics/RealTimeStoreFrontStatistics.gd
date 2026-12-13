# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics
class_name RealTimeStoreFrontStatistics
extends JObject

const jinterfaces_RealTimeStoreFrontStatistics = " StoreFrontStatisticsInterface "
const jclassname_RealTimeStoreFrontStatistics = "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatistics"
var storeFrontAdvertisementsStatisticsInterface = null
var storeFrontUsersStatisticsInterface = null
var storeFrontInventoryStatisticsInterface = null
var storeFrontOrderHistoryStatisticsInterface = null

func jfields_RealTimeStoreFrontStatistics():
    return self

func jinit_RealTimeStoreFrontStatistics_1(storeFrontInterface):
    super.jinit_JObject_0()
    self.jfields_RealTimeStoreFrontStatistics()
    self.storeFrontAdvertisementsStatisticsInterface = StoreFrontAdvertisementsStatistics.new().jinit_StoreFrontAdvertisementsStatistics_1(storeFrontInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeFrontUsersStatisticsInterface = StoreFrontUsersStatistics.new().jinit_StoreFrontUsersStatistics_1(storeFrontInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeFrontInventoryStatisticsInterface = StoreFrontInventoryStatistics.new().jinit_StoreFrontInventoryStatistics_1(storeFrontInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeFrontOrderHistoryStatisticsInterface = StoreFrontOrdersHistoryStatistics.new().jinit_StoreFrontOrdersHistoryStatistics_1(storeFrontInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getAdvertisements_0():
    return self.storeFrontAdvertisementsStatisticsInterface

func getUsers_0():
    return self.storeFrontUsersStatisticsInterface

func getInventory_0():
    return self.storeFrontInventoryStatisticsInterface

func getOrders_0():
    return self.storeFrontOrderHistoryStatisticsInterface

