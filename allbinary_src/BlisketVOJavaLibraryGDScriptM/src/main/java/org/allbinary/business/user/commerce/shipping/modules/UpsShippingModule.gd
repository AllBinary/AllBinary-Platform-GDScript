# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
class_name UpsShippingModule
extends JObject

const jinterfaces_UpsShippingModule = " ShippingInterface "
const jclassname_UpsShippingModule = "org.allbinary.business.user.commerce.shipping.modules.UpsShippingModule"
var name = "UPS"
var description = "Brown Mail"

func jfields_UpsShippingModule():
    return self

func jinit_UpsShippingModule_0():
    super.jinit_JObject_0()
    self.jfields_UpsShippingModule()
    pass
    return self

func getCost_1(order):
    return Money.new().jinit_Money_0()

func getDescription_0():
    return self.description

func getName_0():
    return self.name

