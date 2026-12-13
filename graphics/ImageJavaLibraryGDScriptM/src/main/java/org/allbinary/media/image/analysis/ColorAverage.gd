# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
class_name ColorAverage
extends JObject

const jinterfaces_ColorAverage = " "
const jclassname_ColorAverage = "org.allbinary.media.image.analysis.ColorAverage"
var avgRed = 0.0
var avgGreen = 0.0
var avgBlue = 0.0

func jfields_ColorAverage():
    return self

func jinit_ColorAverage_0():
    super.jinit_JObject_0()
    self.jfields_ColorAverage()
    setAvgRed_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAvgGreen_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAvgBlue_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("getAvgRed(): ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendfloat_1(getAvgRed_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("getAvgRed(): ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendfloat_1(getAvgRed_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("getAvgGreen(): ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendfloat_1(getAvgGreen_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func getAvgRed_0():
    return self.avgRed

func setAvgRed_1(avgRed):
    self.avgRed = avgRed

func getAvgGreen_0():
    return self.avgGreen

func setAvgGreen_1(avgGreen):
    self.avgGreen = avgGreen

func getAvgBlue_0():
    return self.avgBlue

func setAvgBlue_1(avgBlue):
    self.avgBlue = avgBlue

