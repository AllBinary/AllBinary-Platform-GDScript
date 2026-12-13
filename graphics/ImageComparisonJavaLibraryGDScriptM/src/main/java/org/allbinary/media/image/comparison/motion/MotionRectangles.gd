# Generated Code Do Not Modify
# package org.allbinary.media.image.comparison.motion
class_name MotionRectangles
extends JObject

const jinterfaces_MotionRectangles = " "
const jclassname_MotionRectangles = "org.allbinary.media.image.comparison.motion.MotionRectangles"
var name = null
var rectangleVector = null
var imageComparisonResult = null
var MAX_PIXEL_DISTANCE_THRESHOLD = 2

func jfields_MotionRectangles():
    return self

func jinit_MotionRectangles_2(name, imageComparisonResult):
    super.jinit_JObject_0()
    self.jfields_MotionRectangles()
    self.name = name
    setImageComparisonResult_1(imageComparisonResult)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setVector_1(BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getVector_0():
    return self.rectangleVector

func setVector_1(rectangleVector):
    self.rectangleVector = rectangleVector

func getName_0():
    return self.name

func getImageComparisonResult_0():
    return self.imageComparisonResult

func setImageComparisonResult_1(imageComparisonResult):
    self.imageComparisonResult = imageComparisonResult

