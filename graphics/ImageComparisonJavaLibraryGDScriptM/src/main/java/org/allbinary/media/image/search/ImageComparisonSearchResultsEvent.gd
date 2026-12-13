# Generated Code Do Not Modify
# package org.allbinary.media.image.search
class_name ImageComparisonSearchResultsEvent
extends AllBinaryEventObject

const jinterfaces_ImageComparisonSearchResultsEvent = " "
const jclassname_ImageComparisonSearchResultsEvent = "org.allbinary.media.image.search.ImageComparisonSearchResultsEvent"
var imageComparisonSearch = null

func jfields_ImageComparisonSearchResultsEvent():
    return self

func jinit_ImageComparisonSearchResultsEvent_2(anyType, imageComparisonSearch):
    super.jinit_AllBinaryEventObject_1(anyType)
    self.jfields_ImageComparisonSearchResultsEvent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setImageComparisonSearch_1(imageComparisonSearch)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getImageComparisonSearch_0():
    return self.imageComparisonSearch

func setImageComparisonSearch_1(imageComparisonSearch):
    self.imageComparisonSearch = imageComparisonSearch

