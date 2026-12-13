# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
class_name RemoteHighScoresProcessorFactory
extends JObject

const jinterfaces_RemoteHighScoresProcessorFactory = " "
const jclassname_RemoteHighScoresProcessorFactory = "org.allbinary.game.score.remote.RemoteHighScoresProcessorFactory"
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_RemoteHighScoresProcessorFactory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_RemoteHighScoresProcessorFactory()
    SINGLETON = value
    return value

static var jclinitstate_RemoteHighScoresProcessorFactory = false
static func jclinit_RemoteHighScoresProcessorFactory():
    if jclinitstate_RemoteHighScoresProcessorFactory:
        return
    jclinitstate_RemoteHighScoresProcessorFactory = true
    SINGLETON = RemoteHighScoresProcessor.new().jinit_RemoteHighScoresProcessor_0()

func jfields_RemoteHighScoresProcessorFactory():
    return self

func jinit_RemoteHighScoresProcessorFactory_0():
    jclinit_RemoteHighScoresProcessorFactory()
    super.jinit_JObject_0()
    self.jfields_RemoteHighScoresProcessorFactory()
    return self

static func getInstance_0():
    jclinit_RemoteHighScoresProcessorFactory()
    return RemoteHighScoresProcessorFactory.SINGLETON

