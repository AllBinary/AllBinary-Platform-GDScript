# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.orders.history
class_name StoreFrontOrdersHistoryStatisticsView
extends JObject

const jinterfaces_StoreFrontOrdersHistoryStatisticsView = " DomNodeInterface "
const jclassname_StoreFrontOrdersHistoryStatisticsView = "org.allbinary.business.context.modules.storefront.statistics.orders.history.StoreFrontOrdersHistoryStatisticsView"
var storeFrontOrdersHistoryStatisticsInterface = null

func jfields_StoreFrontOrdersHistoryStatisticsView():
    return self

func jinit_StoreFrontOrdersHistoryStatisticsView_1(storeFrontOrdersHistoryStatisticsInterface):
    super.jinit_JObject_0()
    self.jfields_StoreFrontOrdersHistoryStatisticsView()
    self.storeFrontOrdersHistoryStatisticsInterface = storeFrontOrdersHistoryStatisticsInterface
    return self

func toXmlNode_1(document):
    var hashMap = self.storeFrontOrdersHistoryStatisticsInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, StoreFrontOrdersHistoryStatisticsData.getInstance_0().NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

