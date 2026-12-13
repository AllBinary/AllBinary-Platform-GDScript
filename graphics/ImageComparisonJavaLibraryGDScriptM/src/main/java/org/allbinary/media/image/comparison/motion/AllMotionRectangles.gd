# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name AllMotionRectangles
extends MotionRectangles

const jinterfaces_AllMotionRectangles = " "
const jclassname_AllMotionRectangles = "org.allbinary.media.image.comparison.motion.AllMotionRectangles"
static var NAME = "allMotionRectangles_"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_AllMotionRectangles():
    return self

func jinit_AllMotionRectangles_1(imageComparisonResult):
    super.jinit_MotionRectangles_2(AllMotionRectangles.NAME, imageComparisonResult)
    self.jfields_AllMotionRectangles()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    createMotionRectangles_1(imageComparisonResult)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func createMotionRectangles_1(imageComparisonInfo):
    var vector = imageComparisonInfo.getNonMatchingPixelVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var pixelDelta = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            addPixelDeltaToAMotionRectangle_1(pixelDelta)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addPixelDeltaToExistingMotionRectangle_1(pixelDelta):
    var vector = getVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < size):
            var motionRectangle = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if shouldPixelDeltaPartOfMotionRectangle_2(motionRectangle, pixelDelta):
                var newWidth = (((int(pixelDelta.getPoint_0().getX_0() - motionRectangle.getRectangle_0().x) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                var newHeight = (((int(pixelDelta.getPoint_0().getY_0() - motionRectangle.getRectangle_0().y) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (newWidth < motionRectangle.getRectangle_0().width):
                    newWidth = motionRectangle.getRectangle_0().width
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                if (newHeight < motionRectangle.getRectangle_0().height):
                    newHeight = motionRectangle.getRectangle_0().height
                    if JThrowable.any_pending and JThrowable.pending != null: return false
                if JThrowable.any_pending and JThrowable.pending != null: return false
                motionRectangle.getRectangle_0().setSize_2(newWidth, newHeight)
                if JThrowable.any_pending and JThrowable.pending != null: return false
                return true
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func addPixelDeltaToAMotionRectangle_1(pixelDelta):
    if (not addPixelDeltaToExistingMotionRectangle_1(pixelDelta)):
        var newRectangle = Rectangle.new().jinit_Rectangle_4(pixelDelta.getPoint_0().getX_0(), pixelDelta.getPoint_0().getY_0(), 1, 1)
        if JThrowable.any_pending and JThrowable.pending != null: return
        var motionRectangle = MotionRectangle.new().jinit_MotionRectangle_1(newRectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
        motionRectangle.getPixelDeltaVector_0().add_1(pixelDelta)
        if JThrowable.any_pending and JThrowable.pending != null: return
        getVector_0().add_1(motionRectangle)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func shouldPixelDeltaPartOfMotionRectangle_2(motionRectangle, pixelDelta):
    var isPixelLeftOfTheRectangle = false
    if (motionRectangle.getRectangle_0().y > pixelDelta.getPoint_0().getY_0()):
        JThrowable.jraise(Exception.new().jinit_Exception_1("PixelAboveTheRectangle"))
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (motionRectangle.getRectangle_0().x > pixelDelta.getPoint_0().getX_0()):
        isPixelLeftOfTheRectangle = true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (not isPixelLeftOfTheRectangle):
        return isPixelDeltaLikelyPartOfMotionRectangle_2(motionRectangle, pixelDelta)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func isPixelDeltaLikelyPartOfMotionRectangle_2(motionRectangle, pixelDelta):
    var maxX = (((int(motionRectangle.getRectangle_0().x + motionRectangle.getRectangle_0().width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var maxY = (((int(motionRectangle.getRectangle_0().y + motionRectangle.getRectangle_0().height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var horizontalDistance = (((int(pixelDelta.getPoint_0().getX_0() - maxX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var verticalDistance = (((int(pixelDelta.getPoint_0().getY_0() - maxY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((horizontalDistance < self.MAX_PIXEL_DISTANCE_THRESHOLD) and (verticalDistance < self.MAX_PIXEL_DISTANCE_THRESHOLD)):
        return true
    return false

