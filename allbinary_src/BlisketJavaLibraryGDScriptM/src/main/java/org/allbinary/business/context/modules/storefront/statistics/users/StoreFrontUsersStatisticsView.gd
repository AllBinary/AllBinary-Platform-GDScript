# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront.statistics.users
class_name StoreFrontUsersStatisticsView
extends JObject

const jinterfaces_StoreFrontUsersStatisticsView = " DomNodeInterface "
const jclassname_StoreFrontUsersStatisticsView = "org.allbinary.business.context.modules.storefront.statistics.users.StoreFrontUsersStatisticsView"
var storeFrontUsersStatisticsInterface = null

func jfields_StoreFrontUsersStatisticsView():
    return self

func jinit_StoreFrontUsersStatisticsView_1(storeFrontUsersStatisticsInterface):
    super.jinit_JObject_0()
    self.jfields_StoreFrontUsersStatisticsView()
    self.storeFrontUsersStatisticsInterface = storeFrontUsersStatisticsInterface
    return self

func toXmlNode_1(document):
    var hashMap = self.storeFrontUsersStatisticsInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, StoreFrontUsersStatisticsData.getInstance_0().NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

