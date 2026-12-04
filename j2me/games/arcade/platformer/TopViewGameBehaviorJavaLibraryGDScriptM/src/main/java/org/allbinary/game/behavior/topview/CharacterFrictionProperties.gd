# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
class_name CharacterFrictionProperties
extends FrictionProperties

const jinterfaces_CharacterFrictionProperties = " "
const jclassname_CharacterFrictionProperties = "org.allbinary.game.behavior.topview.CharacterFrictionProperties"
var WATER_FRICTION_NOMINATOR = 0
var AIR_FRICTION_NOMINATOR = 0
var COLLISION_FRICTION_NOMINATOR = 0

func jfields_CharacterFrictionProperties():
    return self

func jinit_CharacterFrictionProperties_3(airFriction, waterFriction, collisionFriction):
    super.jinit_FrictionProperties_0()
    self.jfields_CharacterFrictionProperties()
    self.AIR_FRICTION_NOMINATOR = J.jint(FrictionData.getFrictionDenominator_0() - airFriction)
    if JThrowable.pending != null: return self
    self.COLLISION_FRICTION_NOMINATOR = J.jint(FrictionData.getFrictionDenominator_0() - collisionFriction)
    if JThrowable.pending != null: return self
    self.WATER_FRICTION_NOMINATOR = J.jint(FrictionData.getFrictionDenominator_0() - waterFriction)
    if JThrowable.pending != null: return self
    return self

func getWATER_FRICTION_NOMINATOR_0():
    return self.WATER_FRICTION_NOMINATOR

func getAIR_FRICTION_NOMINATOR_0():
    return self.AIR_FRICTION_NOMINATOR

func getCOLLISION_FRICTION_NOMINATOR_0():
    return self.COLLISION_FRICTION_NOMINATOR

