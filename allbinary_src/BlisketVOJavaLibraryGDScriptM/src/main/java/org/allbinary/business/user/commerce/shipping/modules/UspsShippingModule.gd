# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
class_name UspsShippingModule
extends JObject

const jinterfaces_UspsShippingModule = " ShippingInterface "
const jclassname_UspsShippingModule = "org.allbinary.business.user.commerce.shipping.modules.UspsShippingModule"
var name = "USPS"
var description = "Snail Mail"

func jfields_UspsShippingModule():
    return self

func jinit_UspsShippingModule_0():
    super.jinit_JObject_0()
    self.jfields_UspsShippingModule()
    pass
    return self

func getCost_1(order):
    return Money.new().jinit_Money_0()

func getDescription_0():
    return self.description

func getName_0():
    return self.name

