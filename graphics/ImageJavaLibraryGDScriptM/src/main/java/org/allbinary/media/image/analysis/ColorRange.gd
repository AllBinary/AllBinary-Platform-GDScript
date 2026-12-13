# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
class_name ColorRange
extends JObject

const jinterfaces_ColorRange = " ColorRangeInterface "
const jclassname_ColorRange = "org.allbinary.media.image.analysis.ColorRange"
var minRed = 0
var maxRed = 0
var minGreen = 0
var maxGreen = 0
var minBlue = 0
var maxBlue = 0

func jfields_ColorRange():
    return self

func jinit_ColorRange_0():
    super.jinit_JObject_0()
    self.jfields_ColorRange()
    self.minRed = 0
    self.maxRed = 0
    self.minGreen = 0
    self.maxGreen = 0
    self.minBlue = 0
    self.maxBlue = 0
    return self

func getMinRed_0():
    return self.minRed

func setMinRed_1(minRed):
    self.minRed = minRed

func getMaxRed_0():
    return self.maxRed

func setMaxRed_1(maxRed):
    self.maxRed = maxRed

func getMinGreen_0():
    return self.minGreen

func setMinGreen_1(minGreen):
    self.minGreen = minGreen

func getMaxGreen_0():
    return self.maxGreen

func setMaxGreen_1(maxGreen):
    self.maxGreen = maxGreen

func getMinBlue_0():
    return self.minBlue

func setMinBlue_1(minBlue):
    self.minBlue = minBlue

func getMaxBlue_0():
    return self.maxBlue

func setMaxBlue_1(maxBlue):
    self.maxBlue = maxBlue

func isInRange_1(color):
    if ((((((color.getRed_0() >= getMinRed_0()) and (color.getRed_0() <= getMaxRed_0())) and (color.getGreen_0() >= getMinGreen_0())) and (color.getGreen_0() <= getMaxGreen_0())) and (color.getBlue_0() >= getMinBlue_0())) and (color.getBlue_0() <= getMaxBlue_0())):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("getMinRed(): ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getMinRed_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("getMaxRed(): ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getMaxRed_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("getMinGreen(): ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getMinGreen_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("getMaxGreen(): ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getMaxGreen_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("getMinBlue(): ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getMinGreen_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(CommonSeps.getInstance_0().NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("getMaxBlue(): ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getMaxBlue_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

