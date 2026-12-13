# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.advertisements
class_name StoreFrontAdvertisementsStatisticsView
extends JObject

const jinterfaces_StoreFrontAdvertisementsStatisticsView = " DomNodeInterface "
const jclassname_StoreFrontAdvertisementsStatisticsView = "org.allbinary.business.context.modules.storefront.statistics.advertisements.StoreFrontAdvertisementsStatisticsView"
var storeFrontAdvertisementsStatisticsInterface = null

func jfields_StoreFrontAdvertisementsStatisticsView():
    return self

func jinit_StoreFrontAdvertisementsStatisticsView_1(storeFrontAdvertisementsStatisticsInterface):
    super.jinit_JObject_0()
    self.jfields_StoreFrontAdvertisementsStatisticsView()
    self.storeFrontAdvertisementsStatisticsInterface = storeFrontAdvertisementsStatisticsInterface
    return self

func toXmlNode_1(document):
    var hashMap = self.storeFrontAdvertisementsStatisticsInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, StoreFrontAdvertisementsStatisticsData.getInstance_0().NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

