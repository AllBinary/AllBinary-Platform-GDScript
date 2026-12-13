# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name CreditCardTypeFactory
extends JObject

const jinterfaces_CreditCardTypeFactory = " "
const jclassname_CreditCardTypeFactory = "org.allbinary.business.user.commerce.money.payment.types.CreditCardTypeFactory"
var VISA = null
var MASTERCARD = null
var DISCOVER = null
var AMERICANEXPRESS = null
static var instance = null
static func jget_instance():
    jclinit_CreditCardTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_CreditCardTypeFactory()
    instance = value
    return value

static var jclinitstate_CreditCardTypeFactory = false
static func jclinit_CreditCardTypeFactory():
    if jclinitstate_CreditCardTypeFactory:
        return
    jclinitstate_CreditCardTypeFactory = true
    instance = CreditCardTypeFactory.new().jinit_CreditCardTypeFactory_0()

func jfields_CreditCardTypeFactory():
    self.VISA = CreditCardType.new().jinit_CreditCardType_1("Visa")
    self.MASTERCARD = CreditCardType.new().jinit_CreditCardType_1("MasterCard")
    self.DISCOVER = CreditCardType.new().jinit_CreditCardType_1("Discover")
    self.AMERICANEXPRESS = CreditCardType.new().jinit_CreditCardType_1("AMX")
    return self

func jinit_CreditCardTypeFactory_0():
    jclinit_CreditCardTypeFactory()
    super.jinit_JObject_0()
    self.jfields_CreditCardTypeFactory()
    return self

static func getInstance_0():
    jclinit_CreditCardTypeFactory()
    return CreditCardTypeFactory.instance

