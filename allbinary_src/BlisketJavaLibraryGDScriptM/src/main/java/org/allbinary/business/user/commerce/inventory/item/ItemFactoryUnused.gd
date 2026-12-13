# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item
class_name ItemFactoryUnused
extends JObject

const jinterfaces_ItemFactoryUnused = " "
const jclassname_ItemFactoryUnused = "org.allbinary.business.user.commerce.inventory.item.ItemFactoryUnused"

func jfields_ItemFactoryUnused():
    return self

func jinit_ItemFactoryUnused_0():
    super.jinit_JObject_0()
    self.jfields_ItemFactoryUnused()
    pass
    return self

static func getInstance_1_HashMap(hashMap):
    return Item.new().jinit_Item_1(hashMap)

static func getInstance_1_HttpServletRequest(request):
    return Item.new().jinit_Item_1(RequestParams.new().jinit_RequestParams_1(request).toHashMap_0())

