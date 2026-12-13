# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics
class_name RealTimeStoreFrontStatisticsView
extends JObject

const jinterfaces_RealTimeStoreFrontStatisticsView = " DomNodeInterface "
const jclassname_RealTimeStoreFrontStatisticsView = "org.allbinary.business.context.modules.storefront.statistics.RealTimeStoreFrontStatisticsView"
var storeFrontStatisticsInterface = null
var userRole = null

func jfields_RealTimeStoreFrontStatisticsView():
    return self

func jinit_RealTimeStoreFrontStatisticsView_2(storeFrontStatisticsInterface, userRole):
    super.jinit_JObject_0()
    self.jfields_RealTimeStoreFrontStatisticsView()
    self.storeFrontStatisticsInterface = storeFrontStatisticsInterface
    self.userRole = userRole
    return self

func toXmlNode_1(document):
    var node = document.createElement_1(StoreFrontStatisticsData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontAdvertisementsStatisticsInterface = self.storeFrontStatisticsInterface.getAdvertisements_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontAdvertisementsStatisticsDomNodeInterface = StoreFrontAdvertisementsStatisticsView.new().jinit_StoreFrontAdvertisementsStatisticsView_1(storeFrontAdvertisementsStatisticsInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(storeFrontAdvertisementsStatisticsDomNodeInterface.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontInventoryStatisticsInterface = self.storeFrontStatisticsInterface.getInventory_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontInventoryStatisticsDomNodeInterface = StoreFrontInventoryStatisticsView.new().jinit_StoreFrontInventoryStatisticsView_1(storeFrontInventoryStatisticsInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(storeFrontInventoryStatisticsDomNodeInterface.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontOrdersHistoryStatisticsInterface = self.storeFrontStatisticsInterface.getOrders_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontOrdersHistoryStatisticsDomNodeInterface = StoreFrontOrdersHistoryStatisticsView.new().jinit_StoreFrontOrdersHistoryStatisticsView_1(storeFrontOrdersHistoryStatisticsInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(storeFrontOrdersHistoryStatisticsDomNodeInterface.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if J.jsame(self.userRole, UserRoleFactory.getInstance_0().ADMINISTRATOR):
        var storeFrontUsersStatisticsInterface = self.storeFrontStatisticsInterface.getUsers_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var storeFrontUsersStatisticsDomNodeInterface = StoreFrontUsersStatisticsView.new().jinit_StoreFrontUsersStatisticsView_1(storeFrontUsersStatisticsInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        node.appendChild_1(storeFrontUsersStatisticsDomNodeInterface.toXmlNode_1(document))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

