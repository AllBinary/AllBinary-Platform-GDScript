# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name ConsolidateMotionRectangles
extends MotionRectangles

const jinterfaces_ConsolidateMotionRectangles = " "
const jclassname_ConsolidateMotionRectangles = "org.allbinary.media.image.comparison.motion.ConsolidateMotionRectangles"
var logUtil = null
static var NAME = "consolidatedMotionRectangles_"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_ConsolidateMotionRectangles():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_ConsolidateMotionRectangles_1(motionRectangles):
    super.jinit_MotionRectangles_2(ConsolidateMotionRectangles.NAME, motionRectangles.getImageComparisonResult_0())
    self.jfields_ConsolidateMotionRectangles()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var vector = motionRectangles.getVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < size):
            var motionRectangle = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            vector.add_1(motionRectangle.clone_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    consolidateMotionRectangles_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func consolidateMotionRectangles_0():
    var vector = getVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs("Start - Size Before: ") + J.jstr(vector.size_0())), self, "consolidateMotionRectangleConstraints")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var removeVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var motionRectangle = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if true:
                var i = (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                while (i < vector.size_0()):
                    var motionRectangle2 = vector.get_1(i)
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var rectangle = motionRectangle.getRectangle_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var rectangle2 = motionRectangle2.getRectangle_0()
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    var x2 = (((int(rectangle.x + rectangle.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var y2 = (((int(rectangle.y + rectangle.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var rightX = (((int(rectangle2.x + rectangle2.width) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var bottomY = (((int(rectangle2.y + rectangle2.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    if ((((rectangle.x <= rectangle2.x) and (rectangle.y <= rectangle2.y)) and (x2 >= rightX)) and (y2 >= bottomY)):
                        removeVector.add_1(motionRectangle2)
                        if JThrowable.any_pending and JThrowable.pending != null: return
                    if JThrowable.any_pending and JThrowable.pending != null: return
                    i = J.jint(i + 1)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    remove_1(removeVector)
    if JThrowable.any_pending and JThrowable.pending != null: return

func remove_1(removeVector):
    var vector = getVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = removeVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            vector.remove_1(removeVector.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

