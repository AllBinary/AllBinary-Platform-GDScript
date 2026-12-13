# Generated Code Do Not Modify
# package org.allbinary.physics.movement
class_name NoBasicConstantVelocityMovement
extends BasicConstantVelocityMovement

const jinterfaces_NoBasicConstantVelocityMovement = " "
const jclassname_NoBasicConstantVelocityMovement = "org.allbinary.physics.movement.NoBasicConstantVelocityMovement"

func jfields_NoBasicConstantVelocityMovement():
    return self

func jinit_NoBasicConstantVelocityMovement_0():
    super.jinit_BasicConstantVelocityMovement_2(BasicDecimal.jget_ZERO_BIGDECIMAL(), BasicVelocityProperties.new().jinit_BasicVelocityProperties_0())
    self.jfields_NoBasicConstantVelocityMovement()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_1(layer):
    pass

