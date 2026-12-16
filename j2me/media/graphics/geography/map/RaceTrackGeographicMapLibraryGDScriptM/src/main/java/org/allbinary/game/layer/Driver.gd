# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name Driver
extends JObject

const jinterfaces_Driver = " "
const jclassname_Driver = "org.allbinary.game.layer.Driver"
var turnSpeed_pDriver = null
var trackPathSelectionSkill_pDriver = null
var aggression_pDriver = null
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
    self.turnSpeed_pDriver = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    self.trackPathSelectionSkill_pDriver = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    return self

func jinit_Driver_3(turnSpeed, trackPathSelectionSkill, aggression):
    jclinit_Driver()
    super.jinit_JObject_0()
    self.jfields_Driver()
    setTurnSpeed_1(turnSpeed)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setTrackPathSelectionSkill_1(trackPathSelectionSkill)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.aggression_pDriver = aggression
    return self

func getTurnSpeed_0():
    return self.turnSpeed_pDriver

func setTurnSpeed_1(turnSpeed):
    self.turnSpeed_pDriver = turnSpeed

func getTrackPathSelectionSkill_0():
    return self.trackPathSelectionSkill_pDriver

func setTrackPathSelectionSkill_1(trackPathSelectionSkill):
    self.trackPathSelectionSkill_pDriver = trackPathSelectionSkill

func getAggression_0():
    return self.aggression_pDriver

func setAggression_1(aggression):
    self.aggression_pDriver = aggression

