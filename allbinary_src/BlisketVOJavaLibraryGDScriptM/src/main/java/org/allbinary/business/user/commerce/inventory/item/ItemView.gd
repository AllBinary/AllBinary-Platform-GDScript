# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
class_name ItemView
extends JObject

const jinterfaces_ItemView = " "
const jclassname_ItemView = "org.allbinary.business.user.commerce.inventory.item.ItemView"
var itemInterface = null
var vector = null

func jfields_ItemView():
    return self

func jinit_ItemView_2(itemInterface, vector):
    super.jinit_JObject_0()
    self.jfields_ItemView()
    self.itemInterface = itemInterface
    self.vector = vector
    return self

func toXmlNode_1(document):
    var hashMap = self.itemInterface.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var keySet = hashMap.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = document.createElement_1(ItemData.ITEM)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var basicItemView = BasicItemView.new().jinit_BasicItemView_2(self.itemInterface, self.vector)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(basicItemView.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringUtil = StringUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var nameArray = keySet.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(nameArray)
    if true:
        var index = 0
        while (index < size):
            var name = nameArray[index]
            var value = hashMap.get_1(name)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            value = stringUtil.getNonNull_1(value)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(ModDomHelper.createNameValueNodes_3(document, name, value))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var shippingAddressNode = document.createElement_1(StreetAddressData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    shippingAddressNode.appendChild_1(self.itemInterface.getShippingAddress_0().toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

