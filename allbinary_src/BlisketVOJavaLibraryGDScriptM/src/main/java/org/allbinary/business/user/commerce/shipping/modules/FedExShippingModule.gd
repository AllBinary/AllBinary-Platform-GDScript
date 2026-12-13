# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
class_name FedExShippingModule
extends JObject

const jinterfaces_FedExShippingModule = " ShippingInterface "
const jclassname_FedExShippingModule = "org.allbinary.business.user.commerce.shipping.modules.FedExShippingModule"
var name = "FedEx"
var description = "Fast Mail"

func jfields_FedExShippingModule():
    return self

func jinit_FedExShippingModule_0():
    super.jinit_JObject_0()
    self.jfields_FedExShippingModule()
    pass
    return self

func getCost_1(order):
    return Money.new().jinit_Money_0()

func getDescription_0():
    return self.description

func getName_0():
    return self.name

