# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
class_name ImageComparatorConstraints
extends JObject

const jinterfaces_ImageComparatorConstraints = " ImageComparatorConstraintsInterface "
const jclassname_ImageComparatorConstraints = "org.allbinary.input.automation.module.ImageComparatorConstraints"
var logUtil = null
var avoidVector = null
var maxNonMatchingPixelDeltas = 0
var doImageComparisonEveryNthFrame = 0

func jfields_ImageComparatorConstraints():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ImageComparatorConstraints_1(doImageComparisonEveryNthFrame):
    super.jinit_JObject_0()
    self.jfields_ImageComparatorConstraints()
    self.doImageComparisonEveryNthFrame = doImageComparisonEveryNthFrame
    setAvoidVector_1(BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getAvoidVector_0():
    return self.avoidVector

func isColorAllowed_3(frame, point, color):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func isCollisionWithAvoidRectangles_1_Rectangle(rectangle):
    var isCollsionWithAvoidRectangles = false
    var avoidVector = getAvoidVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var size = avoidVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < size):
            var avoidRectangle = avoidVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if RectangleCollisionUtil.isCollision_2(avoidRectangle, rectangle):
                isCollsionWithAvoidRectangles = true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return isCollsionWithAvoidRectangles

func isCollisionWithAvoidRectangles_1_GPoint(point):
    var isCollsionWithAvoidRectangles = false
    var avoidVector = getAvoidVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var size = avoidVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < size):
            var avoidRectangle = avoidVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if RectangleCollisionUtil.isCollision_2(avoidRectangle, point):
                isCollsionWithAvoidRectangles = true
                break
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return isCollsionWithAvoidRectangles

func setAvoidVector_1(avoidVector):
    self.avoidVector = avoidVector

func getMaxNonMatchingPixelDeltas_0():
    return self.maxNonMatchingPixelDeltas

func setMaxNonMatchingPixelDeltas_1(maxNonMatchingPixelDeltas):
    self.maxNonMatchingPixelDeltas = maxNonMatchingPixelDeltas

func isFrameAllowed_1(frame):
    var remainder = (J.jrem(((((int(frame + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)), self.doImageComparisonEveryNthFrame))
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs(" Frame: ") + J.jstr(frame))) + J.jstrs(" remainder: "))) + J.jstr(remainder))) + J.jstrs(" this.doImageComparisonEveryNthFrame: "))) + J.jstr(self.doImageComparisonEveryNthFrame)), self, "isCollisionWithAvoidRectangles")
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (remainder == 0):
        return true
    else:
        return false

func isImageValid_1(bufferedImage):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func log_0():
    var avoidVector = getAvoidVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = avoidVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var avoidRectangle = avoidVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs("Avoid Rectangle: ") + J.jstr(avoidRectangle)), self, "log")
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

