# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.money.payment.types
class_name AuthorizationTypeFactory
extends JObject

const jinterfaces_AuthorizationTypeFactory = " "
const jclassname_AuthorizationTypeFactory = "org.allbinary.business.user.commerce.money.payment.types.AuthorizationTypeFactory"
var NONE = null
var VOICE = null
var RETINAL = null
var IMAGE = null
var DNA = null
var PRINT = null
var CHIP = null
static var instance = null
static func jget_instance():
    jclinit_AuthorizationTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_AuthorizationTypeFactory()
    instance = value
    return value

static var jclinitstate_AuthorizationTypeFactory = false
static func jclinit_AuthorizationTypeFactory():
    if jclinitstate_AuthorizationTypeFactory:
        return
    jclinitstate_AuthorizationTypeFactory = true
    instance = AuthorizationTypeFactory.new().jinit_AuthorizationTypeFactory_0()

func jfields_AuthorizationTypeFactory():
    self.NONE = AuthorizationType.new().jinit_AuthorizationType_1("None")
    self.VOICE = AuthorizationType.new().jinit_AuthorizationType_1("Voice")
    self.RETINAL = AuthorizationType.new().jinit_AuthorizationType_1("Retinal")
    self.IMAGE = AuthorizationType.new().jinit_AuthorizationType_1("Image")
    self.DNA = AuthorizationType.new().jinit_AuthorizationType_1("DNA")
    self.PRINT = AuthorizationType.new().jinit_AuthorizationType_1("Print")
    self.CHIP = AuthorizationType.new().jinit_AuthorizationType_1("Chip")
    return self

func jinit_AuthorizationTypeFactory_0():
    jclinit_AuthorizationTypeFactory()
    super.jinit_JObject_0()
    self.jfields_AuthorizationTypeFactory()
    return self

static func getInstance_0():
    jclinit_AuthorizationTypeFactory()
    return AuthorizationTypeFactory.instance

