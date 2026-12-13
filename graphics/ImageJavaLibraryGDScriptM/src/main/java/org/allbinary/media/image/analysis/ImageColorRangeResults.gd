# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
class_name ImageColorRangeResults
extends JObject

const jinterfaces_ImageColorRangeResults = " "
const jclassname_ImageColorRangeResults = "org.allbinary.media.image.analysis.ImageColorRangeResults"
var colorRangeInterface = null
var matchingPixelsChecked = 0
var totalPixelsChecked = 0

func jfields_ImageColorRangeResults():
    return self

func jinit_ImageColorRangeResults_0():
    super.jinit_JObject_0()
    self.jfields_ImageColorRangeResults()
    setColorRangeInterface_1(ColorRange.new().jinit_ColorRange_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getColorRangeInterface_0():
    return self.colorRangeInterface

func setColorRangeInterface_1(colorRangeInterface):
    self.colorRangeInterface = colorRangeInterface

func getMatchingPixelsChecked_0():
    return self.matchingPixelsChecked

func setMatchingPixelsChecked_1(matchingPixelsChecked):
    self.matchingPixelsChecked = matchingPixelsChecked

func addMatchingPixelsChecked_0():
    self.matchingPixelsChecked = self.matchingPixelsChecked + 1

func getTotalPixelsChecked_0():
    return self.totalPixelsChecked

func addTotalPixelsChecked_0():
    self.totalPixelsChecked = self.totalPixelsChecked + 1

func setTotalPixelsChecked_1(totalPixelsChecked):
    self.totalPixelsChecked = totalPixelsChecked

func getPercent_0():
    return (J.jtofloat(J.jtofloat(getMatchingPixelsChecked_0()) / J.jtofloat(getTotalPixelsChecked_0())))

