# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
class_name NoShippingModule
extends JObject

const jinterfaces_NoShippingModule = " ShippingInterface "
const jclassname_NoShippingModule = "org.allbinary.business.user.commerce.shipping.modules.NoShippingModule"
var commonStrings = null
var name = "No Shipping"
var description = "This shipping method is for items that are not shipped."

func jfields_NoShippingModule():
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_NoShippingModule_0():
    super.jinit_JObject_0()
    self.jfields_NoShippingModule()
    pass
    return self

func getCost_1(order):
    return Money.new().jinit_Money_0()

func getDescription_0():
    return self.description

func getName_0():
    return self.name

