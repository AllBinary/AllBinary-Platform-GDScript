# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script
class_name JTreeInterfaceFactory
extends JObject

const jinterfaces_JTreeInterfaceFactory = " "
const jclassname_JTreeInterfaceFactory = "org.allbinary.input.automation.actions.script.JTreeInterfaceFactory"
var jTreeInterface = null
static var instance = null
static func jget_instance():
    jclinit_JTreeInterfaceFactory()
    return instance
static func jset_instance(value):
    jclinit_JTreeInterfaceFactory()
    instance = value
    return value

static var jclinitstate_JTreeInterfaceFactory = false
static func jclinit_JTreeInterfaceFactory():
    if jclinitstate_JTreeInterfaceFactory:
        return
    jclinitstate_JTreeInterfaceFactory = true
    instance = JTreeInterfaceFactory.new().jinit_JTreeInterfaceFactory_0()

func jfields_JTreeInterfaceFactory():
    return self

func jinit_JTreeInterfaceFactory_0():
    jclinit_JTreeInterfaceFactory()
    super.jinit_JObject_0()
    self.jfields_JTreeInterfaceFactory()
    return self

static func getInstance_0():
    jclinit_JTreeInterfaceFactory()
    return JTreeInterfaceFactory.instance

func set_1(jTreeInterface):
    self.jTreeInterface = jTreeInterface

func getJTreeInterface_0():
    return self.jTreeInterface

