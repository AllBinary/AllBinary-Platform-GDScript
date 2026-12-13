# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
class_name MotionRectangleConstraints
extends JObject

const jinterfaces_MotionRectangleConstraints = " MotionRectangleConstraintsInterface "
const jclassname_MotionRectangleConstraints = "org.allbinary.input.automation.module.MotionRectangleConstraints"
var minDimension = null
var maxDimension = null
var maxMotionRectangles = 0
var minArea = 0

func jfields_MotionRectangleConstraints():
    return self

func jinit_MotionRectangleConstraints_0():
    super.jinit_JObject_0()
    self.jfields_MotionRectangleConstraints()
    pass
    return self

func getMinDimension_0():
    return self.minDimension

func getMaxDimension_0():
    return self.maxDimension

func isTooSmall_1(rectangle):
    if ((rectangle.width < getMinDimension_0().width) or (rectangle.height < getMinDimension_0().height)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isAreaTooSmall_1(rectangle):
    if ((((int(rectangle.width * rectangle.height) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) < getMinArea_0()):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isTooBig_1(rectangle):
    if ((rectangle.width > getMaxDimension_0().width) or (rectangle.height > getMaxDimension_0().height)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isValid_3(frame, bufferedImage, rectangle):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return false

func setMinDimension_1(minDimension):
    self.minDimension = minDimension

func setMaxDimension_1(maxDimension):
    self.maxDimension = maxDimension

func getMaxMotionRectangles_0():
    return self.maxMotionRectangles

func setMaxMotionRectangles_1(maxMotionRectangles):
    self.maxMotionRectangles = maxMotionRectangles

func getMinArea_0():
    return self.minArea

func setMinArea_1(minArea):
    self.minArea = minArea

