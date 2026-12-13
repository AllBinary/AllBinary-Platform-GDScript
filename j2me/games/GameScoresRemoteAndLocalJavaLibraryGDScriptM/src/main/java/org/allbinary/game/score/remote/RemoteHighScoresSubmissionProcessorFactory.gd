# Generated Code Do Not Modify
# package org.allbinary.game.score.remote
class_name RemoteHighScoresSubmissionProcessorFactory
extends JObject

const jinterfaces_RemoteHighScoresSubmissionProcessorFactory = " "
const jclassname_RemoteHighScoresSubmissionProcessorFactory = "org.allbinary.game.score.remote.RemoteHighScoresSubmissionProcessorFactory"
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_RemoteHighScoresSubmissionProcessorFactory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_RemoteHighScoresSubmissionProcessorFactory()
    SINGLETON = value
    return value

static var jclinitstate_RemoteHighScoresSubmissionProcessorFactory = false
static func jclinit_RemoteHighScoresSubmissionProcessorFactory():
    if jclinitstate_RemoteHighScoresSubmissionProcessorFactory:
        return
    jclinitstate_RemoteHighScoresSubmissionProcessorFactory = true
    SINGLETON = RemoteHighScoresSubmissionProcessor.new().jinit_RemoteHighScoresSubmissionProcessor_0()

func jfields_RemoteHighScoresSubmissionProcessorFactory():
    return self

func jinit_RemoteHighScoresSubmissionProcessorFactory_0():
    jclinit_RemoteHighScoresSubmissionProcessorFactory()
    super.jinit_JObject_0()
    self.jfields_RemoteHighScoresSubmissionProcessorFactory()
    return self

static func getInstance_0():
    jclinit_RemoteHighScoresSubmissionProcessorFactory()
    return RemoteHighScoresSubmissionProcessorFactory.SINGLETON

