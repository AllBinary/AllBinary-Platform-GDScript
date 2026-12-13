# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition.processors.input
class_name MouseActionScriptInput
extends BasicProfileActionScriptInput

const jinterfaces_MouseActionScriptInput = " MouseActionScriptInputInterface "
const jclassname_MouseActionScriptInput = "org.allbinary.input.automation.actions.script.condition.processors.input.MouseActionScriptInput"
var logUtil = null
var point = null
var buttons = 0
var mouseActionScriptInputJPanel = null
static var NAME = "Mouse"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_MouseActionScriptInput():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_MouseActionScriptInput_1(node):
    super.jinit_BasicProfileActionScriptInput_2(MouseActionScriptInput.NAME, node)
    self.jfields_MouseActionScriptInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.point = Point.new().jinit_Point_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var actionNode = DomSearchHelper.getNode_2(MouseActionScriptInputData.NAME, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (actionNode != null):
        var nodeList = actionNode.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                var childNode = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                if (J.d_compareTo_1(childNode.getNodeName_0(), MouseActionScriptInputData.BUTTONS) == 0):
                    var buttons = DomNodeHelper.getTextNodeValue_1(childNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    setButtonClicks_1(J.d_intValue_0(Integer.valueOf_1(buttons)))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(childNode.getNodeName_0(), MouseActionScriptInputData.MOVE) == 0):
                    var mouseXNode = DomSearchHelper.getNode_2(MouseActionScriptInputData.MOVE_X, childNode.getChildNodes_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    var mouseXString = DomNodeHelper.getTextNodeValue_1(mouseXNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    var mouseXInteger = Integer.valueOf_1(mouseXString)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    var mouseYNode = DomSearchHelper.getNode_2(MouseActionScriptInputData.MOVE_Y, childNode.getChildNodes_0())
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    var mouseYString = DomNodeHelper.getTextNodeValue_1(mouseYNode)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    var mouseYInteger = Integer.valueOf_1(mouseYString)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    var newPoint = Point.new().jinit_Point_2(J.d_intValue_0(mouseXInteger), J.d_intValue_0(mouseYInteger))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                    setPoint_1(newPoint)
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                else:
                    JThrowable.jraise(Exception.new().jinit_Exception_1("Action Script Input Unknown Node"))
                    return self
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Action Script Input Node Null"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAllowsChildren_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.mouseActionScriptInputJPanel = MouseActionScriptInputJPanel.new().jinit_MouseActionScriptInputJPanel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_MouseActionScriptInput_0():
    super.jinit_BasicProfileActionScriptInput_1(MouseActionScriptInput.NAME)
    self.jfields_MouseActionScriptInput()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.point = Point.new().jinit_Point_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setAllowsChildren_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.mouseActionScriptInputJPanel = MouseActionScriptInputJPanel.new().jinit_MouseActionScriptInputJPanel_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setPoint_1(point):
    self.point = point

func getPoint_0():
    return self.point

func getButtonClicks_0():
    return self.buttons

func setButtonClicks_1(buttons):
    self.buttons = buttons

func showDialog_0():
    self.mouseActionScriptInputJPanel.getMouseActionJDialog_0().setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(MouseActionScriptInputData.BUTTONS, Integer.toString_1(getButtonClicks_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func toXmlNode_1(document):
    var node = super.toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var mouseNode = ModDomHelper.createNodeWithValueNodes_3(document, MouseActionScriptInputData.NAME, toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(mouseNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(MouseActionScriptInputData.MOVE_X, Integer.toString_1(getPoint_0().x))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2(MouseActionScriptInputData.MOVE_Y, Integer.toString_1(getPoint_0().y))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    mouseNode.appendChild_1(ModDomHelper.createNodeWithValueNodes_3(document, MouseActionScriptInputData.MOVE, hashMap))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func process_1(frame):
    MouseInputAutomationProcessor.process_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func log_0():
    var buttonStringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    buttonStringBuffer.append_1("1: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var booleanFactory = BooleanFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (((getButtonClicks_0() & JInputEvent.BUTTON1_MASK)) != 0):
        buttonStringBuffer.append_1(booleanFactory.TRUE_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        buttonStringBuffer.append_1(booleanFactory.FALSE_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    buttonStringBuffer.append_1(" 2: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (((getButtonClicks_0() & JInputEvent.BUTTON2_MASK)) != 0):
        buttonStringBuffer.append_1(booleanFactory.TRUE_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        buttonStringBuffer.append_1(booleanFactory.FALSE_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    buttonStringBuffer.append_1(" 3: ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (((getButtonClicks_0() & JInputEvent.BUTTON3_MASK)) != 0):
        buttonStringBuffer.append_1(booleanFactory.TRUE_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        buttonStringBuffer.append_1(booleanFactory.FALSE_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs((J.jstrs((J.jstrs((J.jstrs((J.jstrs("Input Type: ") + J.jstrs(getInputRobotInterface_0().getName_0()))) + J.jstrs(" Point: "))) + J.jstr(getPoint_0()))) + J.jstrs(" Buttons Clicked: "))) + J.jstrs(J.d_toString_0(buttonStringBuffer))), self, "log")
    if JThrowable.any_pending and JThrowable.pending != null: return

