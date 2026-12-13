# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector
class_name YAxisMathVector
extends MathVector

const jinterfaces_YAxisMathVector = " "
const jclassname_YAxisMathVector = "org.allbinary.logic.math.vector.YAxisMathVector"

func jfields_YAxisMathVector():
    return self

func jinit_YAxisMathVector_2(magnitudeBasicDecimal, direction):
    super.jinit_MathVector_2(magnitudeBasicDecimal, direction)
    self.jfields_YAxisMathVector()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    calculate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getResult_0():
    return self.resultBasicDecimal

func calculate_0():
    var result = YAxisMathVectorUtil.calculate_2(getMagnitude_0().getUnscaled_0(), getDirection_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.resultBasicDecimal = BasicDecimal.new().jinit_BasicDecimal_1(result)
    if JThrowable.any_pending and JThrowable.pending != null: return

