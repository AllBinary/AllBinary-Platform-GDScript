# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.basket
class_name BasketReview
extends JObject

const jinterfaces_BasketReview = " "
const jclassname_BasketReview = "org.allbinary.business.user.commerce.inventory.basket.BasketReview"
var items = null

func jfields_BasketReview():
    self.items = BasicArrayListD.new().jinit_BasicArrayListD_0()
    return self

func jinit_BasketReview_0():
    super.jinit_JObject_0()
    self.jfields_BasketReview()
    pass
    return self

func isValid_0():
    return true

func addItem_1(item):
    self.items.add_1(item)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getItems_0():
    return self.items

func removeItem_1(id):
    var itemArray = self.items.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(itemArray)
    if true:
        var index = 0
        while (index < size):
            var item = itemArray[index]
            if (J.d_compareTo_1(item.getId_0(), id) == 0):
                self.items.remove_1(item)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func adjustItem_2(id, num):
    var itemArray = self.items.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(itemArray)
    if true:
        var index = 0
        while (index < size):
            var item = itemArray[index]
            if (J.d_compareTo_1(item.getId_0(), id) == 0):
                item.setNumber_1(num)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTotalWeight_0():
    var weightFloat = 0.0
    var itemArray = self.items.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(itemArray)
    if true:
        var index = 0
        while (index < size):
            var item = itemArray[index]
            weightFloat = J.jtofloat(weightFloat + J.d_floatValue_0(float(item.getWeight_0())))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(float(weightFloat))

func getNumberOfItems_0():
    return self.items.size_0()

func getIds_0():
    var idSet = HashSet.new().jinit_HashSet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var itemArray = self.items.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(itemArray)
    if true:
        var index = 0
        while (index < size):
            var item = itemArray[index]
            idSet.add_1(item.getId_0())
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return idSet

func getNumberOf_1(id):
    var itemArray = self.items.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(itemArray)
    if true:
        var index = 0
        while (index < size):
            var item = itemArray[index]
            if (J.d_compareTo_1(item.getId_0(), id) == 0):
                return item.getNumber_0()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return 0

func toXmlNode_1(document):
    var node = document.createElement_1(BasketData.BASKET)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var itemArray = self.items.toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = J.jlen(itemArray)
    if true:
        var index = 0
        while (index < size):
            var item = itemArray[index]
            node.appendChild_1(ItemView.new().jinit_ItemView_2(item, BasicArrayListD.new().jinit_BasicArrayListD_0()).toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

