# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageUnifierCell
extends JObject

const jinterfaces_ImageUnifierCell = " "
const jclassname_ImageUnifierCell = "org.allbinary.media.image.ImageUnifierCell"
var width = null
var height = null

func jfields_ImageUnifierCell():
    return self

func jinit_ImageUnifierCell_2(width, height):
    super.jinit_JObject_0()
    self.jfields_ImageUnifierCell()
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

