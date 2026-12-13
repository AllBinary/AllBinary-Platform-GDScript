# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
class_name Item
extends BasicItem

const jinterfaces_Item = " OrderItemInterface "
const jclassname_Item = "org.allbinary.business.user.commerce.inventory.item.Item"
var group = null
var tax = null
var shippingType = null
var shippingCost = null
var shippedDate = null
var shippingAddress = null
var special = null

func jfields_Item():
    return self

func jinit_Item_1(itemHashMap):
    super.jinit_BasicItem_1(itemHashMap)
    self.jfields_Item()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setData_1(itemHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Item_0():
    super.jinit_BasicItem_0()
    self.jfields_Item()
    var EMPTY = StringUtil.getInstance_0().EMPTY_STRING
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.group = EMPTY
    self.tax = EMPTY
    self.shippingType = EMPTY
    self.shippingCost = EMPTY
    self.shippingAddress = StreetAddress.new().jinit_StreetAddress_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setData_1(itemHashMap):
    self.group = itemHashMap.get_1(ShippingMethodData.GROUP)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.tax = itemHashMap.get_1(OrderHistoryData.TAX)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingType = itemHashMap.get_1(ShippingMethodData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingCost = itemHashMap.get_1(ShippingMethodData.COST)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippedDate = itemHashMap.get_1(OrderHistoryData.SHIPPEDDATE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    itemHashMap.put_2(StreetAddressData.NAME, itemHashMap.get_1(ShippingAddressData.NAME))
    if JThrowable.any_pending and JThrowable.pending != null: return
    itemHashMap.put_2(StreetAddressData.STREET, itemHashMap.get_1(ShippingAddressData.STREET))
    if JThrowable.any_pending and JThrowable.pending != null: return
    itemHashMap.put_2(StreetAddressData.CITY, itemHashMap.get_1(ShippingAddressData.CITY))
    if JThrowable.any_pending and JThrowable.pending != null: return
    itemHashMap.put_2(StreetAddressData.STATE, itemHashMap.get_1(ShippingAddressData.STATE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    itemHashMap.put_2(StreetAddressData.CODE, itemHashMap.get_1(ShippingAddressData.CODE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    itemHashMap.put_2(StreetAddressData.COUNTRY, itemHashMap.get_1(ShippingAddressData.COUNTRY))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.shippingAddress = StreetAddress.new().jinit_StreetAddress_1(itemHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setGroup_1(value):
    self.group = value

func setTax_1(value):
    self.tax = value

func setShippingType_1(value):
    self.shippingType = value

func setShippingCost_1(value):
    self.shippingCost = value

func setShippingAddress_1(value):
    self.shippingAddress = value

func setSpecial_1(value):
    self.special = value

func getGroup_0():
    return self.group

func getTax_0():
    return self.tax

func getShippingType_0():
    return self.shippingType

func getShippingCost_0():
    return self.shippingCost

func getShippingAddress_0():
    return self.shippingAddress

func getSpecial_0():
    return self.special

func toHashMap_0():
    var hashMap = super.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ShippingMethodData.GROUP, self.group)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.TAX, self.tax)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ShippingMethodData.NAME, self.shippingType)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ShippingMethodData.COST, self.shippingCost)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(OrderHistoryData.SHIPPEDDATE, self.shippedDate)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(EntryData.getInstance_0().SPECIAL, self.special)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

