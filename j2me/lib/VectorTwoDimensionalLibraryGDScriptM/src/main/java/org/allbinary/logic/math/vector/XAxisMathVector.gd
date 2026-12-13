# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector
class_name XAxisMathVector
extends MathVector

const jinterfaces_XAxisMathVector = " "
const jclassname_XAxisMathVector = "org.allbinary.logic.math.vector.XAxisMathVector"

func jfields_XAxisMathVector():
    return self

func jinit_XAxisMathVector_2(magnitudeBasicDecimal, direction):
    super.jinit_MathVector_2(magnitudeBasicDecimal, direction)
    self.jfields_XAxisMathVector()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    calculate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func calculate_0():
    var result = YAxisMathVectorUtil.calculate_2(getMagnitude_0().getUnscaled_0(), getDirection_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.resultBasicDecimal = BasicDecimal.new().jinit_BasicDecimal_1(result)
    if JThrowable.any_pending and JThrowable.pending != null: return

