# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.shipping.modules
class_name BasicWeightShippingModule
extends JObject

const jinterfaces_BasicWeightShippingModule = " ShippingInterface "
const jclassname_BasicWeightShippingModule = "org.allbinary.business.user.commerce.shipping.modules.BasicWeightShippingModule"
var commonStrings = null
var name = "Basic Shipping (5 to 7 working days)"
var description = "We will soon provide a variety of shipping methods."

func jfields_BasicWeightShippingModule():
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_BasicWeightShippingModule_0():
    super.jinit_JObject_0()
    self.jfields_BasicWeightShippingModule()
    pass
    return self

func getCost_1(order):
    var basket = order.getBasket_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var money = Money.new().jinit_Money_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    money.add_1(basket.getTotalWeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    money.multiply_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    money.add_1("3.50")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return money

func getDescription_0():
    return self.description

func getName_0():
    return self.name

