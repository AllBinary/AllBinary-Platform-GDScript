# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison
class_name ImageComparisonResultsEvent
extends AllBinaryEventObject

const jinterfaces_ImageComparisonResultsEvent = " "
const jclassname_ImageComparisonResultsEvent = "org.allbinary.media.image.comparison.ImageComparisonResultsEvent"
var imageComparisonResult = null

func jfields_ImageComparisonResultsEvent():
    return self

func jinit_ImageComparisonResultsEvent_2(anyType, imageComparisonInfo):
    super.jinit_AllBinaryEventObject_1(anyType)
    self.jfields_ImageComparisonResultsEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setImageComparisonResult_1(imageComparisonInfo)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getImageComparisonResult_0():
    return self.imageComparisonResult

func setImageComparisonResult_1(imageComparisonResult):
    self.imageComparisonResult = imageComparisonResult

