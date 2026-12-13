# Generated Code Do Not Modify
# package org.allbinary.game.behavior.topview
class_name TopViewGameLayerBehavior
extends GameLayerBehavior

const jinterfaces_TopViewGameLayerBehavior = " "
const jclassname_TopViewGameLayerBehavior = "org.allbinary.game.behavior.topview.TopViewGameLayerBehavior"
var maxGravityActionIndex = 0
var isJumpAction = true
var isJumpOver = false
var isFallingWithoutJumpAttempt = false
var gravityActionIndex = 0

func jfields_TopViewGameLayerBehavior():
    return self

func jinit_TopViewGameLayerBehavior_1(maxGravityActionIndex):
    super.jinit_GameLayerBehavior_0()
    self.jfields_TopViewGameLayerBehavior()
    self.maxGravityActionIndex = maxGravityActionIndex
    return self

func gravity_0():
    if (self.gravityActionIndex == 0):
        self.gravityActionIndex = J.jint(self.gravityActionIndex + 1)
        self.isFallingWithoutJumpAttempt = true

func land_1(velocityProperties):
    velocityProperties.getVelocityYBasicDecimalP_0().setint_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    landReset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func landReset_0():
    self.gravityActionIndex = 0
    self.isFallingWithoutJumpAttempt = false
    self.isJumpAction = true
    self.isJumpOver = false

func up_4(velocityProperties, acceleration, jumpBehavior, accelerationMultiplier):
    if (not self.isJumpOver):
        if (self.gravityActionIndex < self.maxGravityActionIndex):
            var acceleration2 = (((int((((int(-acceleration.getForward_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) * accelerationMultiplier) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            if JThrowable.any_pending and JThrowable.pending != null: return
            velocityProperties.getVelocityYBasicDecimalP_0().addint_1(acceleration2)
            if JThrowable.any_pending and JThrowable.pending != null: return
            velocityProperties.limitXYToForwardAndReverseMaxVelocity_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.gravityActionIndex = J.jint(self.gravityActionIndex + 1)
        else:
            pass
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.isJumpAction:
        jumpBehavior.process_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.isJumpAction = false
    if JThrowable.any_pending and JThrowable.pending != null: return

func inputFrames_1(velocityProperties):
    if ((self.gravityActionIndex > 0) and (velocityProperties.getVelocityYBasicDecimalP_0().getUnscaled_0() > 0)):
        self.isJumpOver = true
    if JThrowable.any_pending and JThrowable.pending != null: return

