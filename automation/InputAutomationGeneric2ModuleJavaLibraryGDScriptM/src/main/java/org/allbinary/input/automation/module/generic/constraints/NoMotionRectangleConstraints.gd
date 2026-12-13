# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.constraints
class_name NoMotionRectangleConstraints
extends MotionRectangleConstraints

const jinterfaces_NoMotionRectangleConstraints = " "
const jclassname_NoMotionRectangleConstraints = "org.allbinary.input.automation.module.generic.constraints.NoMotionRectangleConstraints"

func jfields_NoMotionRectangleConstraints():
    return self

func jinit_NoMotionRectangleConstraints_0():
    super.jinit_MotionRectangleConstraints_0()
    self.jfields_NoMotionRectangleConstraints()
    setMinDimension_1(Dimension.new().jinit_Dimension_2(0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMinArea_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMaxDimension_1(Dimension.new().jinit_Dimension_2(Integer.MAX_VALUE, Integer.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setMaxMotionRectangles_1(Integer.MAX_VALUE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isValid_3(frame, bufferedImage, rectangle):
    return true

