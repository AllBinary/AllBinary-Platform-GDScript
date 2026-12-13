# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name Driver
extends JObject

const jinterfaces_Driver = " "
const jclassname_Driver = "org.allbinary.game.layer.Driver"
var turnSpeed = null
var trackPathSelectionSkill = null
var aggression = null
static var NULL_DRIVER = null
static func jget_NULL_DRIVER():
    jclinit_Driver()
    return NULL_DRIVER
static func jset_NULL_DRIVER(value):
    jclinit_Driver()
    NULL_DRIVER = value
    return value

static var jclinitstate_Driver = false
static func jclinit_Driver():
    if jclinitstate_Driver:
        return
    jclinitstate_Driver = true
    NULL_DRIVER = Driver.new().jinit_Driver_3(SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), Aggression.new().jinit_Aggression_3(SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), SmallIntegerSingletonFactory.getInstance_0().getAt_1(0), SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)))

func jfields_Driver():
    self.turnSpeed = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    self.trackPathSelectionSkill = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    return self

func jinit_Driver_3(turnSpeed, trackPathSelectionSkill, aggression):
    jclinit_Driver()
    super.jinit_JObject_0()
    self.jfields_Driver()
    setTurnSpeed_1(turnSpeed)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTrackPathSelectionSkill_1(trackPathSelectionSkill)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.aggression = aggression
    return self

func getTurnSpeed_0():
    return self.turnSpeed

func setTurnSpeed_1(turnSpeed):
    self.turnSpeed = turnSpeed

func getTrackPathSelectionSkill_0():
    return self.trackPathSelectionSkill

func setTrackPathSelectionSkill_1(trackPathSelectionSkill):
    self.trackPathSelectionSkill = trackPathSelectionSkill

func getAggression_0():
    return self.aggression

func setAggression_1(aggression):
    self.aggression = aggression

