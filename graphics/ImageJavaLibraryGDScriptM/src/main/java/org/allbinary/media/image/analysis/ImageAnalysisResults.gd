# Generated Code Do Not Modify
# package org.allbinary.media.image.analysis
class_name ImageAnalysisResults
extends JObject

const jinterfaces_ImageAnalysisResults = " "
const jclassname_ImageAnalysisResults = "org.allbinary.media.image.analysis.ImageAnalysisResults"
var imageColorRangeResults = null
var imageColorResults = null
var averageAmbientLevel = 0.0

func jfields_ImageAnalysisResults():
    return self

func jinit_ImageAnalysisResults_0():
    super.jinit_JObject_0()
    self.jfields_ImageAnalysisResults()
    self.imageColorRangeResults = ImageColorRangeResults.new().jinit_ImageColorRangeResults_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.imageColorResults = ImageColorResults.new().jinit_ImageColorResults_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getImageColorRangeResults_0():
    return self.imageColorRangeResults

func setImageColorRangeResults_1(imageColorRangeResults):
    self.imageColorRangeResults = imageColorRangeResults

func getAverageAmbientLevel_0():
    return self.averageAmbientLevel

func setAverageAmbientLevel_1(averageAmbientLevel):
    self.averageAmbientLevel = averageAmbientLevel

func getImageColorResults_0():
    return self.imageColorResults

func setImageColorResults_1(imageColorResults):
    self.imageColorResults = imageColorResults

