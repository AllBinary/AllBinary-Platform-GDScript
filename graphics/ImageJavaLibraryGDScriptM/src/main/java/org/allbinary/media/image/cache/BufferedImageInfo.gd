# Generated Code Do Not Modify
# package org.allbinary.media.image.cache
class_name BufferedImageInfo
extends JObject

const jinterfaces_BufferedImageInfo = " "
const jclassname_BufferedImageInfo = "org.allbinary.media.image.cache.BufferedImageInfo"
var width = 0
var height = 0
var type = 0

func jfields_BufferedImageInfo():
    return self

func jinit_BufferedImageInfo_3(width, height, type):
    super.jinit_JObject_0()
    self.jfields_BufferedImageInfo()
    self.width = width
    self.height = height
    self.type = type
    return self

func getWidth_0():
    return self.width

func setWidth_1(width):
    self.width = width

func getHeight_0():
    return self.height

func setHeight_1(height):
    self.height = height

func getType_0():
    return self.type

func setType_1(type):
    self.type = type

func toString_0():
    var commonLabels = CommonLabels.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("BufferedImageInfo -")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonLabels.WIDTH_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getWidth_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(commonLabels.HEIGHT_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getHeight_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Type: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getType_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

