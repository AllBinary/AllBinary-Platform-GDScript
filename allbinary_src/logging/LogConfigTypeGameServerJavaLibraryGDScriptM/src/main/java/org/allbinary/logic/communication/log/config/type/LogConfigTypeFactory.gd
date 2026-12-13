# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
class_name LogConfigTypeFactory
extends JObject

const jinterfaces_LogConfigTypeFactory = " "
const jclassname_LogConfigTypeFactory = "org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory"
var NO_DESCRIPTION = "No Description"
var INIT_SERVER = null
var LOBBY_SERVER = null
var GAME_SERVER = null
var GAME_SIMULATOR = null
var CUSTOM_TYPES = null
static var instance = null
static func jget_instance():
    jclinit_LogConfigTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_LogConfigTypeFactory()
    instance = value
    return value

static var jclinitstate_LogConfigTypeFactory = false
static func jclinit_LogConfigTypeFactory():
    if jclinitstate_LogConfigTypeFactory:
        return
    jclinitstate_LogConfigTypeFactory = true
    instance = LogConfigTypeFactory.new().jinit_LogConfigTypeFactory_0()

func jfields_LogConfigTypeFactory():
    self.INIT_SERVER = LogConfigType.new().jinit_LogConfigType_2("Init Server", self.NO_DESCRIPTION)
    self.LOBBY_SERVER = LogConfigType.new().jinit_LogConfigType_2("Lobby Server", self.NO_DESCRIPTION)
    self.GAME_SERVER = LogConfigType.new().jinit_LogConfigType_2("Game Server", self.NO_DESCRIPTION)
    self.GAME_SIMULATOR = LogConfigType.new().jinit_LogConfigType_2("Game Simulator", self.NO_DESCRIPTION)
    self.CUSTOM_TYPES = LogConfigType.new().jinit_LogConfigType_2("Custom Types", self.NO_DESCRIPTION)
    return self

static func getInstance_0():
    jclinit_LogConfigTypeFactory()
    return LogConfigTypeFactory.instance

func jinit_LogConfigTypeFactory_0():
    jclinit_LogConfigTypeFactory()
    super.jinit_JObject_0()
    self.jfields_LogConfigTypeFactory()
    LogConfigTypes.jget_LOGGING().add_1(self.INIT_SERVER)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

