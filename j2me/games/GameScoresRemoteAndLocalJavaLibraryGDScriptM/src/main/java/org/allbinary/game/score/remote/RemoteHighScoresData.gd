# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
class_name RemoteHighScoresData
extends JObject

const jinterfaces_RemoteHighScoresData = " "
const jclassname_RemoteHighScoresData = "org.allbinary.game.score.remote.RemoteHighScoresData"
var HIGH_SCORES = "HIGH_SCORES"
var CUSTOMER_USER_NAME = "CUSTOMER_USER_NAME"
var DISPLAY_NAME = "DISPLAY_NAME"
var SCORE = "SCORE"
var GAME_INFO = "GAME_INFO"
var GAME_CONFIGURATION = "GAME_CONFIGURATION"
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_RemoteHighScoresData()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_RemoteHighScoresData()
    SINGLETON = value
    return value

static var jclinitstate_RemoteHighScoresData = false
static func jclinit_RemoteHighScoresData():
    if jclinitstate_RemoteHighScoresData:
        return
    jclinitstate_RemoteHighScoresData = true
    SINGLETON = RemoteHighScoresData.new().jinit_RemoteHighScoresData_0()

func jfields_RemoteHighScoresData():
    return self

func jinit_RemoteHighScoresData_0():
    jclinit_RemoteHighScoresData()
    super.jinit_JObject_0()
    self.jfields_RemoteHighScoresData()
    return self

static func getInstance_0():
    jclinit_RemoteHighScoresData()
    return RemoteHighScoresData.SINGLETON

