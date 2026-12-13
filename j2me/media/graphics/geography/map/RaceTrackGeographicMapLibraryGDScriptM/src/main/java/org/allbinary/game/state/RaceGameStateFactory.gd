# Generated Code Do Not Modify
# package org.allbinary.game.state
class_name RaceGameStateFactory
extends JObject

const jinterfaces_RaceGameStateFactory = " "
const jclassname_RaceGameStateFactory = "org.allbinary.game.state.RaceGameStateFactory"
var START_GAME_STATE = null
var YELLOW_LIGHT_GAME_STATE = null
var RED_LIGHT_GAME_STATE = null
static var instance = null
static func jget_instance():
    jclinit_RaceGameStateFactory()
    return instance
static func jset_instance(value):
    jclinit_RaceGameStateFactory()
    instance = value
    return value

static var jclinitstate_RaceGameStateFactory = false
static func jclinit_RaceGameStateFactory():
    if jclinitstate_RaceGameStateFactory:
        return
    jclinitstate_RaceGameStateFactory = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_RaceGameStateFactory():
    self.START_GAME_STATE = GameStateFactory.getInstance_0().createGameState_1("START_GAME_STATE")
    self.YELLOW_LIGHT_GAME_STATE = GameStateFactory.getInstance_0().createGameState_1("YELLOW_LIGHT_GAME_STATE")
    self.RED_LIGHT_GAME_STATE = GameStateFactory.getInstance_0().createGameState_1("RED_LIGHT_GAME_STATE")
    return self

func jinit_RaceGameStateFactory_0():
    jclinit_RaceGameStateFactory()
    super.jinit_JObject_0()
    self.jfields_RaceGameStateFactory()
    return self

static func getInstance_0():
    jclinit_RaceGameStateFactory()
    if J.jsame(RaceGameStateFactory.instance, NullUtil.getInstance_0().NULL_OBJECT):
        RaceGameStateFactory.instance = RaceGameStateFactory.new().jinit_RaceGameStateFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return RaceGameStateFactory.instance

