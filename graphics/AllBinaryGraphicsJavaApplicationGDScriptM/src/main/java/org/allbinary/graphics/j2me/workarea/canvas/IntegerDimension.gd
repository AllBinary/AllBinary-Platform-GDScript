# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas
class_name IntegerDimension
extends JObject

const jinterfaces_IntegerDimension = " "
const jclassname_IntegerDimension = "org.allbinary.graphics.j2me.workarea.canvas.IntegerDimension"
var width = 0
var height = 0

func jfields_IntegerDimension():
    return self

func jinit_IntegerDimension_2(width, height):
    super.jinit_JObject_0()
    self.jfields_IntegerDimension()
    setWidth_1(width)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setHeight_1(height)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getWidth_0():
    return self.width

func setWidth_1(width):
    self.width = width

func getHeight_0():
    return self.height

func setHeight_1(height):
    self.height = height

