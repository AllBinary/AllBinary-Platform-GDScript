# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools
class_name PointsDomUtil
extends JObject

const jinterfaces_PointsDomUtil = " "
const jclassname_PointsDomUtil = "org.allbinary.graphics.j2me.workarea.tools.PointsDomUtil"
var LINES = "lines"
var POINTONE = "pointOne"
var POINTTWO = "pointTwo"
var ROTATEDPOINTONE = "rotatedPointOne"
var ROTATEDPOINTTWO = "rotatedPointTwo"
var LINE = "line"
static var instance = null
static func jget_instance():
    jclinit_PointsDomUtil()
    return instance
static func jset_instance(value):
    jclinit_PointsDomUtil()
    instance = value
    return value

static var jclinitstate_PointsDomUtil = false
static func jclinit_PointsDomUtil():
    if jclinitstate_PointsDomUtil:
        return
    jclinitstate_PointsDomUtil = true
    instance = PointsDomUtil.new().jinit_PointsDomUtil_0()

func jfields_PointsDomUtil():
    return self

func jinit_PointsDomUtil_0():
    jclinit_PointsDomUtil()
    super.jinit_JObject_0()
    self.jfields_PointsDomUtil()
    return self

static func getInstance_0():
    jclinit_PointsDomUtil()
    return PointsDomUtil.instance

func toDom_2(canvasDom, pointVector):
    var tempPointVector = PointsUtil.getInstance_0().doTransforms_3(pointVector, float(canvasDom.getAngle_0()), PointFactory.getInstance_0().createXY_2(canvasDom.getDimension_0().getWidth_0(), canvasDom.getDimension_0().getHeight_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var document = WorkAreaJPanel.getDocument_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var linesNode = document.createElement_1(self.LINES)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size2 = tempPointVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = pointVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var firstPoint = null
    var rotatedFirstPoint = null
    var index = 0
    if ((index < size) and (index < size2)):
        rotatedFirstPoint = tempPointVector.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        firstPoint = pointVector.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while ((index < size) and (index < size2)):
        var lineNode = document.createElement_1(self.LINE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rotatedSecondPoint = tempPointVector.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var secondPoint = pointVector.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var pointOneNode = getPointNode_2(firstPoint, self.POINTONE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var pointTwoNode = getPointNode_2(secondPoint, self.POINTTWO)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rotatedPointOneNode = getPointNode_2(rotatedFirstPoint, self.ROTATEDPOINTONE)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        var rotatedPointTwoNode = getPointNode_2(rotatedSecondPoint, self.ROTATEDPOINTTWO)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        lineNode.appendChild_1(pointOneNode)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        lineNode.appendChild_1(pointTwoNode)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        lineNode.appendChild_1(rotatedPointOneNode)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        lineNode.appendChild_1(rotatedPointTwoNode)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        firstPoint = secondPoint
        rotatedFirstPoint = rotatedSecondPoint
        linesNode.appendChild_1(lineNode)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return linesNode

func getPointNode_2(point, pointName):
    var document = WorkAreaJPanel.getDocument_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var pointNode = document.createElement_1(pointName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var xNode = document.createElement_1(PositionStrings.getInstance_0().X)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var xTextNode = document.createTextNode_1(Integer.toString_1(point.getX_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    xNode.appendChild_1(xTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yNode = document.createElement_1(PositionStrings.getInstance_0().Y)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var yTextNode = document.createTextNode_1(Integer.toString_1(point.getY_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    yNode.appendChild_1(yTextNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pointNode.appendChild_1(xNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    pointNode.appendChild_1(yNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return pointNode

