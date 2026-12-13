# Generated Code Do Not Modify
# package org.allbinary.graphics.pipeline
class_name GraphicsPipeline
extends BasicGraphicsPipeline

const jinterfaces_GraphicsPipeline = " "
const jclassname_GraphicsPipeline = "org.allbinary.graphics.pipeline.GraphicsPipeline"

func jfields_GraphicsPipeline():
    return self

func jinit_GraphicsPipeline_1(points):
    super.jinit_BasicGraphicsPipeline_1(points)
    self.jfields_GraphicsPipeline()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func rotateTheta_1(aTheta):
    var newVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = self.pointBasicArrayList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var secondPoint = self.pointBasicArrayList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var secondX = (((float(secondPoint.getX_0()) * Math.cos_1(aTheta))) - ((float(secondPoint.getY_0()) * Math.sin_1(aTheta))))
            if JThrowable.any_pending and JThrowable.pending != null: return
            var secondY = (((float(secondPoint.getX_0()) * Math.sin_1(aTheta))) + ((float(secondPoint.getY_0()) * Math.cos_1(aTheta))))
            if JThrowable.any_pending and JThrowable.pending != null: return
            var point = PointFactory.getInstance_0().createXY_2((J.jd2i(secondX)), (J.jd2i(secondY)))
            if JThrowable.any_pending and JThrowable.pending != null: return
            newVector.add_1(point)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.pointBasicArrayList = newVector

