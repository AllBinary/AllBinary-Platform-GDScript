# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name MotionRectanglesResultsFrameCacheable
extends JObject

const jinterfaces_MotionRectanglesResultsFrameCacheable = " CacheableInterface "
const jclassname_MotionRectanglesResultsFrameCacheable = "org.allbinary.media.image.comparison.motion.MotionRectanglesResultsFrameCacheable"
var motionRectangles = null
var frame = null

func jfields_MotionRectanglesResultsFrameCacheable():
    return self

func jinit_MotionRectanglesResultsFrameCacheable_2(motionRectangles, frame):
    super.jinit_JObject_0()
    self.jfields_MotionRectanglesResultsFrameCacheable()
    self.frame = frame
    setMotionRectangles_1(motionRectangles)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getKey_0():
    return self.frame

func getMotionRectangles_0():
    return self.motionRectangles

func setMotionRectangles_1(motionRectangles):
    self.motionRectangles = motionRectangles

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(getClass_0().getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Frame: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(J.d_toString_0(getKey_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

