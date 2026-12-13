# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
class_name StoreFrontView
extends JObject

const jinterfaces_StoreFrontView = " DomNodeInterface "
const jclassname_StoreFrontView = "org.allbinary.business.context.modules.storefront.StoreFrontView"
var logUtil = null
var storeFrontInterface = null

func jfields_StoreFrontView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreFrontView_1(storeFrontInterface):
    super.jinit_JObject_0()
    self.jfields_StoreFrontView()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.logUtil.putF_3((J.jstrs("Constructing: StoreFrontView for: ") + J.jstrs(storeFrontInterface.getName_0())), self, commonStrings.GET_INSTANCE)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.storeFrontInterface = storeFrontInterface
    return self

func toXmlNode_1(document):
    var hashMap = self.storeFrontInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var storeFrontData = StoreFrontData.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(storeFrontData.CURRENTHOMEHOSTNAME, self.storeFrontInterface.getCurrentHomeHostName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(storeFrontData.CURRENTHOMEHOSTNAMEPATH, self.storeFrontInterface.getCurrentHomeHostNamePath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(storeFrontData.CURRENTHOSTNAME, self.storeFrontInterface.getCurrentHostName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(storeFrontData.CURRENTHOSTNAMEPATH, self.storeFrontInterface.getCurrentHostNamePath_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(BasketData.NAME, self.storeFrontInterface.getBasketName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNameValueNodes_3(document, storeFrontData.NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

