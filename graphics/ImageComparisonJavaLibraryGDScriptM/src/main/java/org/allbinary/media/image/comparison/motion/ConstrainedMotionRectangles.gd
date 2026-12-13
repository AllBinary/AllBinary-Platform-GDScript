# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name ConstrainedMotionRectangles
extends MotionRectangles

const jinterfaces_ConstrainedMotionRectangles = " "
const jclassname_ConstrainedMotionRectangles = "org.allbinary.media.image.comparison.motion.ConstrainedMotionRectangles"
var logUtil = null
var motionRectangleConstraintsInterface = null
static var NAME = "constrainedMotionRectangles_"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_ConstrainedMotionRectangles():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ConstrainedMotionRectangles_2(motionRectangleConstraintsInterface, motionRectangles):
    super.jinit_MotionRectangles_2(ConstrainedMotionRectangles.NAME, motionRectangles.getImageComparisonResult_0())
    self.jfields_ConstrainedMotionRectangles()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMotionRectangleConstraintsInterface_1(motionRectangleConstraintsInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func applyMotionRectangleConstraints_1(motionRectangles):
    self.logUtil.putF_3((J.jstrs("Start - Size Before: ") + J.jstr(motionRectangles.getVector_0().size_0())), self, "applyMotionRectangleConstraints")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bufferedImageArray = motionRectangles.getImageComparisonResult_0().getBufferedImages_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var bufferedImage = bufferedImageArray[1]
    var vector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var vector2 = motionRectangles.getVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = vector2.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                index = J.jint(index + 1)
            if not ((index < size)): break
            var motionRectangle = vector2.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var rectangle = motionRectangle.getRectangle_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            var isTooSmall = getMotionRectangleConstraintsInterface_0().isTooSmall_1(rectangle)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if isTooSmall:
                continue
            var isAreaTooSmall = getMotionRectangleConstraintsInterface_0().isAreaTooSmall_1(rectangle)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if isAreaTooSmall:
                continue
            var isTooBig = getMotionRectangleConstraintsInterface_0().isTooBig_1(rectangle)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if isTooBig:
                continue
            var isValid = getMotionRectangleConstraintsInterface_0().isValid_3(getImageComparisonResult_0().getFrameTwo_0(), bufferedImage, motionRectangle.getRectangle_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (not isValid):
                continue
            if ((((not isTooSmall) and (not isAreaTooSmall)) and (not isTooBig)) and isValid):
                vector.add_1(motionRectangle)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    setVector_1(vector)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getMotionRectangleConstraintsInterface_0():
    return self.motionRectangleConstraintsInterface

func setMotionRectangleConstraintsInterface_1(motionRectangleConstraintsInterface):
    self.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface

