# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name FinalPositionRaceTrackFactory
extends JObject

const jinterfaces_FinalPositionRaceTrackFactory = " "
const jclassname_FinalPositionRaceTrackFactory = "org.allbinary.media.graphics.geography.map.racetrack.FinalPositionRaceTrackFactory"
static var FIRST_POSITION = 1
static func jget_FIRST_POSITION():
    jclinit_FinalPositionRaceTrackFactory()
    return FIRST_POSITION
static func jset_FIRST_POSITION(value):
    jclinit_FinalPositionRaceTrackFactory()
    FIRST_POSITION = value
    return value
static var index = 0
static func jget_index():
    jclinit_FinalPositionRaceTrackFactory()
    return index
static func jset_index(value):
    jclinit_FinalPositionRaceTrackFactory()
    index = value
    return value

static var jclinitstate_FinalPositionRaceTrackFactory = false
static func jclinit_FinalPositionRaceTrackFactory():
    if jclinitstate_FinalPositionRaceTrackFactory:
        return
    jclinitstate_FinalPositionRaceTrackFactory = true
    index = FinalPositionRaceTrackFactory.FIRST_POSITION

func jfields_FinalPositionRaceTrackFactory():
    return self

func jinit_FinalPositionRaceTrackFactory_0():
    jclinit_FinalPositionRaceTrackFactory()
    super.jinit_JObject_0()
    self.jfields_FinalPositionRaceTrackFactory()
    pass
    return self

static func getInstance_0():
    jclinit_FinalPositionRaceTrackFactory()
    var jtemp1 = FinalPositionRaceTrackFactory.index
    FinalPositionRaceTrackFactory.index = J.jint(FinalPositionRaceTrackFactory.index + 1)
    return jtemp1

static func reset_0():
    jclinit_FinalPositionRaceTrackFactory()
    FinalPositionRaceTrackFactory.index = FinalPositionRaceTrackFactory.FIRST_POSITION

