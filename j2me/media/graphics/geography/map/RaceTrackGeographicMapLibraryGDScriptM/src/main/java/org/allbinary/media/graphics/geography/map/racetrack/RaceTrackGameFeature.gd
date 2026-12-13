# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackGameFeature
extends GameFeature

const jinterfaces_RaceTrackGameFeature = " "
const jclassname_RaceTrackGameFeature = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackGameFeature"
static var MINI_MAP = null
static func jget_MINI_MAP():
    jclinit_RaceTrackGameFeature()
    return MINI_MAP
static func jset_MINI_MAP(value):
    jclinit_RaceTrackGameFeature()
    MINI_MAP = value
    return value
static var AUTO_FINISH_AI = null
static func jget_AUTO_FINISH_AI():
    jclinit_RaceTrackGameFeature()
    return AUTO_FINISH_AI
static func jset_AUTO_FINISH_AI(value):
    jclinit_RaceTrackGameFeature()
    AUTO_FINISH_AI = value
    return value

static var jclinitstate_RaceTrackGameFeature = false
static func jclinit_RaceTrackGameFeature():
    if jclinitstate_RaceTrackGameFeature:
        return
    jclinitstate_RaceTrackGameFeature = true
    MINI_MAP = RaceTrackGameFeature.new().jinit_RaceTrackGameFeature_1("Mini Map")
    AUTO_FINISH_AI = RaceTrackGameFeature.new().jinit_RaceTrackGameFeature_1("Auto Finish AI")

func jfields_RaceTrackGameFeature():
    return self

func jinit_RaceTrackGameFeature_1(name):
    jclinit_RaceTrackGameFeature()
    super.jinit_GameFeature_1(name)
    self.jfields_RaceTrackGameFeature()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

