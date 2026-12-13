# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name MotionRectangle
extends JObject

const jinterfaces_MotionRectangle = " Cloneable "
const jclassname_MotionRectangle = "org.allbinary.media.image.comparison.motion.MotionRectangle"
var rectangle = null
var pixelDeltaVector = null

func jfields_MotionRectangle():
    return self

func jinit_MotionRectangle_1(rectangle):
    super.jinit_JObject_0()
    self.jfields_MotionRectangle()
    setRectangle_1(rectangle)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setPixelDeltaVector_1(BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getRectangle_0():
    return self.rectangle

func setRectangle_1(rectangle):
    self.rectangle = rectangle

func getPixelDeltaVector_0():
    return self.pixelDeltaVector

func setPixelDeltaVector_1(pixelDeltaVector):
    self.pixelDeltaVector = pixelDeltaVector

func clone_0():
    var motionRectangle = MotionRectangle.new().jinit_MotionRectangle_1(getRectangle_0().clone_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    motionRectangle.setPixelDeltaVector_1(getPixelDeltaVector_0().clone_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return motionRectangle

