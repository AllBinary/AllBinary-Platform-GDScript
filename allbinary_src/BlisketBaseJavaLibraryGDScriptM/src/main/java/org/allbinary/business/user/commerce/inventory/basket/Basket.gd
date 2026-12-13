# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.basket
class_name Basket
extends JObject

const jinterfaces_Basket = " BasketInterface Serializable "
const jclassname_Basket = "org.allbinary.business.user.commerce.inventory.basket.Basket"
var items = null

func jfields_Basket():
    self.items = StdUtil.getInstance_0().createHashMap_0()
    return self

func jinit_Basket_0():
    super.jinit_JObject_0()
    self.jfields_Basket()
    pass
    return self

func addItem_2(id, num):
    if self.items.containsKey_1(id):
        var oldNumStr = J.jnewstring(self.items.get_1(id))
        if JThrowable.any_pending and JThrowable.pending != null: return
        var oldNumInt = Integer.valueOf_1(oldNumStr)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var numInt = Integer.valueOf_1(num)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var newNumInt = (J.d_intValue_0(oldNumInt) + J.d_intValue_0(numInt))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.items.put_2(id, J.d_toString_0(newNumInt))
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.items.put_2(id, num)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeItem_1(id):
    self.items.remove_1(id)
    if JThrowable.any_pending and JThrowable.pending != null: return

func adjustItem_2(id, num):
    if (J.d_intValue_0(Integer.valueOf_1(num)) > 0):
        self.items.put_2(id, num)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.items.remove_1(id)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTotalWeight_0():
    var itemsAndNumberInBasket = getItems_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var totalWeight = Money.new().jinit_Money_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (itemsAndNumberInBasket.size_0() > 0):
        var items = itemsAndNumberInBasket.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var product = null
        var weightFloat = null
        var itemArray = items.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var size = J.jlen(itemArray)
        if true:
            var index = 0
            while (index < size):
                product = J.jnewstring(itemArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                weightFloat = float(InventoryEntity.new().jinit_InventoryEntity_0().getWeight_1(product))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                weightFloat = float((J.d_floatValue_0(getNumberOf_1(product)) * J.d_floatValue_0(weightFloat)))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                totalWeight.add_1(J.d_toString_0(weightFloat))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(totalWeight)

func getNumberOfItems_0():
    return self.items.size_0()

func getIds_0():
    var set = self.items.keySet_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return set

func getItems_0():
    return self.items

func getNumberOf_1(product):
    var numStr = self.items.get_1(product)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return Integer.valueOf_1(numStr)

func getSubTotal_0():
    var itemsAndNumberInBasket = getItems_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var subTotal = Money.new().jinit_Money_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (itemsAndNumberInBasket.size_0() > 0):
        var items = itemsAndNumberInBasket.keySet_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var inventoryEntityFactory = InventoryEntityFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var inventoryEntity = inventoryEntityFactory.getInventoryEntityInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var itemArray = items.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var size = J.jlen(itemArray)
        if true:
            var index = 0
            while (index < size):
                var product = J.jnewstring(itemArray[index])
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var itemInterface = inventoryEntity.getItem_1(product)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                var productTotal = itemInterface.getPrice_0()
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                productTotal.multiply_1(J.d_intValue_0(getNumberOf_1(product)))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                subTotal.add_1(J.d_toString_0(productTotal))
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return subTotal

