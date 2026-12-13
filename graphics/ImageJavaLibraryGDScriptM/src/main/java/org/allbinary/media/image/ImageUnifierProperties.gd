# Generated Code Do Not Modify
# package org.allbinary.media.image
class_name ImageUnifierProperties
extends JObject

const jinterfaces_ImageUnifierProperties = " "
const jclassname_ImageUnifierProperties = "org.allbinary.media.image.ImageUnifierProperties"
var rows = null
var columns = null
var imageUnifierCell = null

func jfields_ImageUnifierProperties():
    return self

func jinit_ImageUnifierProperties_0():
    super.jinit_JObject_0()
    self.jfields_ImageUnifierProperties()
    pass
    return self

func getWidth_0():
    return (J.d_intValue_0(getColumns_0()) * J.d_intValue_0(getImageUnifierCell_0().getWidth_0()))

func getHeight_0():
    return (J.d_intValue_0(getRows_0()) * J.d_intValue_0(getImageUnifierCell_0().getHeight_0()))

func getRows_0():
    return self.rows

func setRows_1(rows):
    self.rows = rows

func getColumns_0():
    return self.columns

func setColumns_1(columns):
    self.columns = columns

func getImageUnifierCell_0():
    return self.imageUnifierCell

func setImageUnifierCell_1(imageUnifierCell):
    self.imageUnifierCell = imageUnifierCell

