# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.inventory
class_name StoreFrontInventoryStatisticsView
extends JObject

const jinterfaces_StoreFrontInventoryStatisticsView = " DomNodeInterface "
const jclassname_StoreFrontInventoryStatisticsView = "org.allbinary.business.context.modules.storefront.statistics.inventory.StoreFrontInventoryStatisticsView"
var storeFrontInventoryStatisticsInterface = null

func jfields_StoreFrontInventoryStatisticsView():
    return self

func jinit_StoreFrontInventoryStatisticsView_1(storeFrontInventoryStatisticsInterface):
    super.jinit_JObject_0()
    self.jfields_StoreFrontInventoryStatisticsView()
    self.storeFrontInventoryStatisticsInterface = storeFrontInventoryStatisticsInterface
    return self

func toXmlNode_1(document):
    var hashMap = self.storeFrontInventoryStatisticsInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, StoreFrontInventoryStatisticsData.getInstance_0().NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

