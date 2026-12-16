# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTrackFrictionProperties
extends JObject

const jinterfaces_RaceTrackFrictionProperties = " "
const jclassname_RaceTrackFrictionProperties = "org.allbinary.media.graphics.geography.map.racetrack.RaceTrackFrictionProperties"
var ROAD_FRICTION_NOMINATOR_pRaceTrackFrictionProperties = 0
var GROUND_FRICTION_NOMINATOR_pRaceTrackFrictionProperties = 0

func jfields_RaceTrackFrictionProperties():
    return self

func jinit_RaceTrackFrictionProperties_2(roadFriction, groundFriction):
    super.jinit_JObject_0()
    self.jfields_RaceTrackFrictionProperties()
    self.ROAD_FRICTION_NOMINATOR_pRaceTrackFrictionProperties = (((int(FrictionData.getFrictionDenominator_0() - roadFriction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.GROUND_FRICTION_NOMINATOR_pRaceTrackFrictionProperties = (((int(FrictionData.getFrictionDenominator_0() - groundFriction) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getRoadFrictionNominator_0():
    return self.ROAD_FRICTION_NOMINATOR_pRaceTrackFrictionProperties

func getGroundFrictionNominator_0():
    return self.GROUND_FRICTION_NOMINATOR_pRaceTrackFrictionProperties

