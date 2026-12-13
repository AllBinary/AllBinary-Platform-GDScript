# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name MotionRectanglesResultsEvent
extends AllBinaryEventObject

const jinterfaces_MotionRectanglesResultsEvent = " "
const jclassname_MotionRectanglesResultsEvent = "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsEvent"
var frame = null
var motionRectangles = null

func jfields_MotionRectanglesResultsEvent():
    return self

func jinit_MotionRectanglesResultsEvent_3(anyType, frame, motionRectangles):
    super.jinit_AllBinaryEventObject_1(anyType)
    self.jfields_MotionRectanglesResultsEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.frame = frame
    setMotionRectangles_1(motionRectangles)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getMotionRectangles_0():
    return self.motionRectangles

func setMotionRectangles_1(motionRectangles):
    self.motionRectangles = motionRectangles

func getFrame_0():
    return self.frame

