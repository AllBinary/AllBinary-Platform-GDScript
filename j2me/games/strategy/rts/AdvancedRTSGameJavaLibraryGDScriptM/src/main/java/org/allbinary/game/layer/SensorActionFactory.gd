# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name SensorActionFactory
extends JObject

const jinterfaces_SensorActionFactory = " "
const jclassname_SensorActionFactory = "org.allbinary.game.layer.SensorActionFactory"
var ATTACK = null
var EVADE = null
static var instance = null
static func jget_instance():
    jclinit_SensorActionFactory()
    return instance
static func jset_instance(value):
    jclinit_SensorActionFactory()
    instance = value
    return value

static var jclinitstate_SensorActionFactory = false
static func jclinit_SensorActionFactory():
    if jclinitstate_SensorActionFactory:
        return
    jclinitstate_SensorActionFactory = true
    instance = SensorActionFactory.new().jinit_SensorActionFactory_0()

func jfields_SensorActionFactory():
    self.ATTACK = SensorAction.new().jinit_SensorAction_1("Attack")
    self.EVADE = SensorAction.new().jinit_SensorAction_1("Evade")
    return self

static func getInstance_0():
    jclinit_SensorActionFactory()
    return SensorActionFactory.instance

func jinit_SensorActionFactory_0():
    jclinit_SensorActionFactory()
    super.jinit_JObject_0()
    self.jfields_SensorActionFactory()
    pass
    return self

