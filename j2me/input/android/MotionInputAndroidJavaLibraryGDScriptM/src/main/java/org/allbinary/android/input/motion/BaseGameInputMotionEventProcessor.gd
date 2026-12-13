# Generated Code Do Not Modify
# package org.allbinary.android.input.motion
class_name BaseGameInputMotionEventProcessor
extends MotionEventProcessor

const jinterfaces_BaseGameInputMotionEventProcessor = " "
const jclassname_BaseGameInputMotionEventProcessor = "org.allbinary.android.input.motion.BaseGameInputMotionEventProcessor"
var commonStrings = null
var gameMotionGestureListener = null

func jfields_BaseGameInputMotionEventProcessor():
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_BaseGameInputMotionEventProcessor_0():
    super.jinit_MotionEventProcessor_0()
    self.jfields_BaseGameInputMotionEventProcessor()
    self.gameMotionGestureListener = GameMotionGestureListener.new().jinit_GameMotionGestureListener_1(MotionGestureReceiveInterfaceFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    addListener_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func process_1(motionEvent):
    pass

func addListener_0():
    var motionGesturesHandler = BasicMotionGesturesHandler.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    motionGesturesHandler.addListenerInterface_1(self.gameMotionGestureListener)
    if JThrowable.any_pending and JThrowable.pending != null: return

