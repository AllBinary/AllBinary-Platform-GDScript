# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
class_name PickUpShippingModule
extends JObject

const jinterfaces_PickUpShippingModule = " ShippingInterface "
const jclassname_PickUpShippingModule = "org.allbinary.business.user.commerce.shipping.modules.PickUpShippingModule"
var commonStrings = null
var name = "No Shipping (For Pickup Orders Only)"
var description = "This shipping method is for pickup orders only."

func jfields_PickUpShippingModule():
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_PickUpShippingModule_0():
    super.jinit_JObject_0()
    self.jfields_PickUpShippingModule()
    pass
    return self

func getCost_1(order):
    return Money.new().jinit_Money_0()

func getDescription_0():
    return self.description

func getName_0():
    return self.name

