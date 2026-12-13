# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name TenderTypeFactory
extends JObject

const jinterfaces_TenderTypeFactory = " "
const jclassname_TenderTypeFactory = "org.allbinary.business.user.commerce.money.payment.types.TenderTypeFactory"
var CREDITCARD = null
var CHECK = null
var ACH = null
static var instance = null
static func jget_instance():
    jclinit_TenderTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_TenderTypeFactory()
    instance = value
    return value

static var jclinitstate_TenderTypeFactory = false
static func jclinit_TenderTypeFactory():
    if jclinitstate_TenderTypeFactory:
        return
    jclinitstate_TenderTypeFactory = true
    instance = TenderTypeFactory.new().jinit_TenderTypeFactory_0()

func jfields_TenderTypeFactory():
    self.CREDITCARD = TenderType.new().jinit_TenderType_1("Credit Card")
    self.CHECK = TenderType.new().jinit_TenderType_1("Check")
    self.ACH = TenderType.new().jinit_TenderType_1("Ach")
    return self

func jinit_TenderTypeFactory_0():
    jclinit_TenderTypeFactory()
    super.jinit_JObject_0()
    self.jfields_TenderTypeFactory()
    return self

static func getInstance_0():
    jclinit_TenderTypeFactory()
    return TenderTypeFactory.instance

