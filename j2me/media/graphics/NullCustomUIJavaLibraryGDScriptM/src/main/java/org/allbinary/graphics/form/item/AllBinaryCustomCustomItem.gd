# Generated Code Do Not Modify
# package org.allbinary.graphics.form.item
class_name AllBinaryCustomCustomItem
extends ABCustomItem

const jinterfaces_AllBinaryCustomCustomItem = " UpdateMyFontInterface "
const jclassname_AllBinaryCustomCustomItem = "org.allbinary.graphics.form.item.AllBinaryCustomCustomItem"
var updateMyFontProcessor = null
var myFontProcessor = null

func jfields_AllBinaryCustomCustomItem():
    self.updateMyFontProcessor = UpdateMyFontProcessor.new().jinit_UpdateMyFontProcessor_1(self)
    self.myFontProcessor = self.updateMyFontProcessor
    return self

func jinit_AllBinaryCustomCustomItem_3(label, backgroundBasicColor, foregroundBasicColor):
    super.jinit_ABCustomItem_3(label, backgroundBasicColor, foregroundBasicColor)
    self.jfields_AllBinaryCustomCustomItem()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateMeasurement_1(graphics):
    pass

