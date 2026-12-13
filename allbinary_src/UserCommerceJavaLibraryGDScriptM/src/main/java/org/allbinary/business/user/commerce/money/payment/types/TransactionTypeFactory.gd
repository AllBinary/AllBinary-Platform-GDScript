# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name TransactionTypeFactory
extends JObject

const jinterfaces_TransactionTypeFactory = " "
const jclassname_TransactionTypeFactory = "org.allbinary.business.user.commerce.money.payment.types.TransactionTypeFactory"
var SALE = null
var CREDIT = null
var AUTHORIZATION = null
var DELAYEDCAPTURE = null
var VOID = null
var INQUIRY = null
static var instance = null
static func jget_instance():
    jclinit_TransactionTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_TransactionTypeFactory()
    instance = value
    return value

static var jclinitstate_TransactionTypeFactory = false
static func jclinit_TransactionTypeFactory():
    if jclinitstate_TransactionTypeFactory:
        return
    jclinitstate_TransactionTypeFactory = true
    instance = TransactionTypeFactory.new().jinit_TransactionTypeFactory_0()

func jfields_TransactionTypeFactory():
    self.SALE = TransactionType.new().jinit_TransactionType_1("Sale")
    self.CREDIT = TransactionType.new().jinit_TransactionType_1("Credit")
    self.AUTHORIZATION = TransactionType.new().jinit_TransactionType_1("Authorization")
    self.DELAYEDCAPTURE = TransactionType.new().jinit_TransactionType_1("Delayed Capture")
    self.VOID = TransactionType.new().jinit_TransactionType_1("Void")
    self.INQUIRY = TransactionType.new().jinit_TransactionType_1("Inquiry")
    return self

func jinit_TransactionTypeFactory_0():
    jclinit_TransactionTypeFactory()
    super.jinit_JObject_0()
    self.jfields_TransactionTypeFactory()
    return self

static func getInstance_0():
    jclinit_TransactionTypeFactory()
    return TransactionTypeFactory.instance

