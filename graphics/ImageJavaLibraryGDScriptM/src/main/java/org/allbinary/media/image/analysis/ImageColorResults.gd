# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
class_name ImageColorResults
extends JObject

const jinterfaces_ImageColorResults = " "
const jclassname_ImageColorResults = "org.allbinary.media.image.analysis.ImageColorResults"
var colorRange = null
var colorAverage = null

func jfields_ImageColorResults():
    return self

func jinit_ImageColorResults_0():
    super.jinit_JObject_0()
    self.jfields_ImageColorResults()
    setColorRange_1(ColorRange.new().jinit_ColorRange_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getColorRange_0().setMaxRed_1((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getColorRange_0().setMaxGreen_1((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getColorRange_0().setMaxBlue_1((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getColorRange_0().setMinRed_1(256)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getColorRange_0().setMinGreen_1(256)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getColorRange_0().setMinBlue_1(256)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setColorAverage_1(ColorAverage.new().jinit_ColorAverage_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getColorRange_0():
    return self.colorRange

func setColorRange_1(colorRange):
    self.colorRange = colorRange

func getColorAverage_0():
    return self.colorAverage

func setColorAverage_1(colorAverage):
    self.colorAverage = colorAverage

