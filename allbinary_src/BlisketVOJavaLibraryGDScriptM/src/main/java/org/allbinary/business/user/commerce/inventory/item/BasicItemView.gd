# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
class_name BasicItemView
extends JObject

const jinterfaces_BasicItemView = " DomNodeInterface "
const jclassname_BasicItemView = "org.allbinary.business.user.commerce.inventory.item.BasicItemView"
var logUtil = null
var commonStrings = null
var basicItemData = null
var itemInterface = null
var vector = null

func jfields_BasicItemView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.basicItemData = BasicItemData.getInstance_0()
    return self

func jinit_BasicItemView_2(itemInterface, vector):
    super.jinit_JObject_0()
    self.jfields_BasicItemView()
    self.itemInterface = itemInterface
    self.vector = vector
    return self

func toXmlNode_1(document):
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().PRODUCTSEARCHLOGGING):
        self.logUtil.putF_3(self.commonStrings.START, self, "toXmlNode")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = self.itemInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var EMPTY_STRING = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(self.basicItemData.IMAGE, EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keySet = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = document.createElement_1(self.basicItemData.ITEM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nameArray = keySet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size2 = J.jlen(nameArray)
    if true:
        var index = 0
        while (index < size2):
            var name = nameArray[index]
            var value = hashMap.get_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            value = stringUtil.getNonNull_1(value)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, name, value))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var totalNode = ModDomHelper.createNameValueNodes_3(document, self.basicItemData.TOTAL, J.d_toString_0(self.itemInterface.getTotal_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(totalNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = self.vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var domNodeInterface = self.vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            var customNode = domNodeInterface.toXmlNode_1(document)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(customNode)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func toXmlDoc_0():
    return J.jnil()

func view_0():
    return J.jnil()

