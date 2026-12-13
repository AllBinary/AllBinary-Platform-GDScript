# Generated Code Do Not Modify
# package org.allbinary.logic.math.vector
class_name MathVector
extends JObject

const jinterfaces_MathVector = " MathVectorInterface "
const jclassname_MathVector = "org.allbinary.logic.math.vector.MathVector"
var magnitudeBasicDecimal = null
var direction = 0
var resultBasicDecimal = null

func jfields_MathVector():
    return self

func jinit_MathVector_2(magnitudeBasicDecimal, direction):
    super.jinit_JObject_0()
    self.jfields_MathVector()
    self.magnitudeBasicDecimal = magnitudeBasicDecimal
    self.direction = direction
    return self

func getMagnitude_0():
    return self.magnitudeBasicDecimal

func getDirection_0():
    return self.direction

func getResult_0():
    return self.resultBasicDecimal

