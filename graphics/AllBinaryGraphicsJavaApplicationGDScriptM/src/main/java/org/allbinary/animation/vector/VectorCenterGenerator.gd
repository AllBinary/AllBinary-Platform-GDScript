# Generated Code Do Not Modify
# package org.allbinary.animation.vector
class_name VectorCenterGenerator
extends JObject

const jinterfaces_VectorCenterGenerator = " "
const jclassname_VectorCenterGenerator = "org.allbinary.animation.vector.VectorCenterGenerator"
var logUtil = null
var commonStrings = null
var minX = 0
var minY = 0
var maxX = 0
var maxY = 0
var dx = 0
var dy = 0
var width = 0
var height = 0

func jfields_VectorCenterGenerator():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.minX = Integer.MAX_VALUE
    self.minY = Integer.MAX_VALUE
    self.maxX = Integer.MIN_VALUE
    self.maxY = Integer.MIN_VALUE
    return self

func jinit_VectorCenterGenerator_0():
    super.jinit_JObject_0()
    self.jfields_VectorCenterGenerator()
    pass
    return self

func calculate_1(hashMap):
    var graphicItemArray = hashMap.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(graphicItemArray)
    if true:
        var index = 0
        while (index < size):
            var item = hashMap.get_1(graphicItemArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(item.getName_0(), LinesGraphicItem.getStaticName_0()):
                getInstance_1(item.getPointsInterface_0().getPoints_0())
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("minX: ") + J.jstr(self.minX))) + J.jstrs(" minY: "))) + J.jstr(self.minY))) + J.jstrs(" maxX: "))) + J.jstr(self.maxX))) + J.jstrs(" maxY: "))) + J.jstr(self.maxY)), self, self.commonStrings.GET_INSTANCE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setWidth_1((((int(self.maxX - self.minX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setHeight_1((((int(self.maxY - self.minY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var max = getWidth_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (getHeight_0() > max):
        max = getHeight_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var middle = J.jdiv(max, 2)
    var commonLabels = CommonLabels.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var s = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(commonLabels.WIDTH_LABEL).appendint_1(getWidth_0()).append_1(commonLabels.HEIGHT_LABEL).appendint_1(getHeight_0()).append_1(" max: ").appendint_1(max).append_1(" middle: ").appendint_1(middle))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(s, self, self.commonStrings.GET_INSTANCE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var currentMiddleX = (((int(self.minX + J.jdiv(getWidth_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var currentMiddleY = (((int(self.minY + J.jdiv(getHeight_0(), 2)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.dx = (((int(middle - currentMiddleX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.dy = (((int(middle - currentMiddleY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func transform_1(hashMap):
    calculate_1(hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(" dx: ").appendint_1(self.dx).append_1(" dy: ").appendint_1(self.dy)), self, self.commonStrings.GET_INSTANCE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var graphicItemArray = hashMap.keySet_0().toArray_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = J.jlen(graphicItemArray)
    if true:
        var index = 0
        while (index < size):
            var item = hashMap.get_1(graphicItemArray[index])
            if JThrowable.any_pending and JThrowable.pending != null: return
            var list = VectorCenterGenerator.translate_3(item.getPointsInterface_0().getPoints_0(), self.dx, self.dy)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var newPoints = Points.new().jinit_Points_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            newPoints.addPoints_1(list)
            if JThrowable.any_pending and JThrowable.pending != null: return
            item.setPointsInterface_1(newPoints)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getInstance_1(pointVector):
    while true:
        var size = pointVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var point = pointVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (point.getX_0() < self.minX):
                    self.minX = point.getX_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (point.getX_0() > self.maxX):
                    self.maxX = point.getX_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (point.getY_0() < self.minY):
                    self.minY = point.getY_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (point.getY_0() > self.maxY):
                    self.maxY = point.getY_0()
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.GET_INSTANCE, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func translate_3(list, x, y):
    var graphicsPipe = BasicGraphicsPipeline.new().jinit_BasicGraphicsPipeline_1(list)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    graphicsPipe.createMatrix_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    graphicsPipe.translate_2(x, y)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return graphicsPipe.getMatrix_0()

func getWidth_0():
    return self.width

func setWidth_1(width):
    self.width = width

func getHeight_0():
    return self.height

func setHeight_1(height):
    self.height = height

