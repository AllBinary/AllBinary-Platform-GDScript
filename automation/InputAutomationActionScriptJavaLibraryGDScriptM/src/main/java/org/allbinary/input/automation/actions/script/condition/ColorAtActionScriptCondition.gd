# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
class_name ColorAtActionScriptCondition
extends BasicProfileActionScriptCondition

const jinterfaces_ColorAtActionScriptCondition = " ColorAtActionScriptConditionInterface "
const jclassname_ColorAtActionScriptCondition = "org.allbinary.input.automation.actions.script.condition.ColorAtActionScriptCondition"
var logUtil = null
var colorAtActionScriptConditionJPanel = null
var point = null
var colorRangeInterface = null
static var NAME = "If Color At"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_ColorAtActionScriptCondition():
    self.logUtil = LogUtil.getInstance_0()
    self.colorRangeInterface = ColorRange.new().jinit_ColorRange_0()
    return self

func jinit_ColorAtActionScriptCondition_1(node):
    super.jinit_BasicProfileActionScriptCondition_2(ColorAtActionScriptCondition.NAME, node)
    self.jfields_ColorAtActionScriptCondition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.point = Point.new().jinit_Point_2(0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var actionNode = DomSearchHelper.getNode_2(ColorAtActionScriptConditionData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (actionNode != null):
        var nodeList = actionNode.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                var childNode = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                if (J.d_compareTo_1(childNode.getNodeName_0(), ColorAtActionScriptConditionData.LOCATION_X) == 0):
                    var locationX = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    self.point.x = Integer.valueOf_1(locationX)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), ColorAtActionScriptConditionData.LOCATION_Y) == 0):
                    var locationY = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    self.point.y = Integer.valueOf_1(locationY)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), ColorAtActionScriptConditionData.MIN_RED) == 0):
                    var string = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    getColorRangeInterface_0().setMinRed_1(Integer.valueOf_1(string))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), ColorAtActionScriptConditionData.MAX_RED) == 0):
                    var string = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    getColorRangeInterface_0().setMaxRed_1(Integer.valueOf_1(string))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), ColorAtActionScriptConditionData.MIN_GREEN) == 0):
                    var string = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    getColorRangeInterface_0().setMinGreen_1(Integer.valueOf_1(string))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), ColorAtActionScriptConditionData.MAX_GREEN) == 0):
                    var string = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    getColorRangeInterface_0().setMaxGreen_1(Integer.valueOf_1(string))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), ColorAtActionScriptConditionData.MIN_BLUE) == 0):
                    var string = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    getColorRangeInterface_0().setMinBlue_1(Integer.valueOf_1(string))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), ColorAtActionScriptConditionData.MAX_BLUE) == 0):
                    var string = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    getColorRangeInterface_0().setMaxBlue_1(Integer.valueOf_1(string))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Color At Action Script Condition Node Null"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ColorAtActionScriptCondition_0():
    super.jinit_BasicProfileActionScriptCondition_1(ColorAtActionScriptCondition.NAME)
    self.jfields_ColorAtActionScriptCondition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.point = Point.new().jinit_Point_2(0, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    self.colorAtActionScriptConditionJPanel = ColorAtActionScriptConditionJPanel.new().jinit_ColorAtActionScriptConditionJPanel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getPoint_0():
    return self.point

func setPoint_1(point):
    self.point = point

func showDialog_0():
    self.colorAtActionScriptConditionJPanel.getColorAtActionJDialog_0().setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ColorAtActionScriptConditionData.LOCATION_X, Integer.toString_1(getPoint_0().x))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ColorAtActionScriptConditionData.LOCATION_Y, Integer.toString_1(getPoint_0().y))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ColorAtActionScriptConditionData.MIN_RED, Integer.toString_1(getColorRangeInterface_0().getMinRed_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ColorAtActionScriptConditionData.MAX_RED, Integer.toString_1(getColorRangeInterface_0().getMaxRed_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ColorAtActionScriptConditionData.MIN_GREEN, Integer.toString_1(getColorRangeInterface_0().getMinGreen_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ColorAtActionScriptConditionData.MAX_GREEN, Integer.toString_1(getColorRangeInterface_0().getMaxGreen_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ColorAtActionScriptConditionData.MIN_BLUE, Integer.toString_1(getColorRangeInterface_0().getMinBlue_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(ColorAtActionScriptConditionData.MAX_BLUE, Integer.toString_1(getColorRangeInterface_0().getMaxBlue_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = super.toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(document, ColorAtActionScriptConditionData.NAME, toHashMap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func shouldProcess_1(frame):
    var capturedBufferedImageCacheable = (CapturedBufferedImagesCacheSingleton.getInstance_0()).get_1(Long.valueOf_1(frame))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var bufferedImage = capturedBufferedImageCacheable.getBufferedImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var automaticCacheInterface = ColorCacheFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var colorInteger = Integer.valueOf_1(bufferedImage.getRGB_2(getPoint_0().x, getPoint_0().y))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var colorCacheable = automaticCacheInterface.get_1(colorInteger)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var color = colorCacheable.getColor_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if self.colorRangeInterface.isInRange_1(color):
        return super.shouldProcess_1(frame)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func log_0():
    var message = J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("getPoint(): ").append_1(J.d_toString_0(getPoint_0())).append_1(CommonSeps.getInstance_0().NEW_LINE).append_1(J.d_toString_0(getColorRangeInterface_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(message, self, "log")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getColorRangeInterface_0():
    return self.colorRangeInterface

func setColorRangeInterface_1(colorRangeInterface):
    self.colorRangeInterface = colorRangeInterface

