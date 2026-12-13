# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.configuration
class_name InputAutomationModuleConfiguration
extends JObject

const jinterfaces_InputAutomationModuleConfiguration = " "
const jclassname_InputAutomationModuleConfiguration = "org.allbinary.input.automation.module.configuration.InputAutomationModuleConfiguration"
var logUtil = null
var commonStrings = null
var className = null
var name = null
var inputAutomationModuleInterface = null

func jfields_InputAutomationModuleConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_InputAutomationModuleConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleConfiguration()
    pass
    return self

func jinit_InputAutomationModuleConfiguration_2(abeClientInformation, node):
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleConfiguration()
    init_2(abeClientInformation, node)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InputAutomationModuleConfiguration_3(abeClientInformation, name, className):
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleConfiguration()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setClassName_1(className)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_1(abeClientInformation)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_InputAutomationModuleConfiguration_1(inputAutomationModuleInterface):
    super.jinit_JObject_0()
    self.jfields_InputAutomationModuleConfiguration()
    setInputAutomationModuleInterface_1(inputAutomationModuleInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setClassName_1(J.d_getClass_0(self.inputAutomationModuleInterface).getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_2(abeClientInformation, node):
    var nodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (nodeList != null):
        var classNameNode = DomSearchHelper.getNode_2(DynamicObjectData.NAME, nodeList)
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (classNameNode != null):
            setClassName_1(DomNodeHelper.getTextNodeValue_1(classNameNode))
            if JThrowable.any_pending and JThrowable.pending != null: return
            init_1(abeClientInformation)
            if JThrowable.any_pending and JThrowable.pending != null: return
        else:
            self.logUtil.putF_3("Class Node Null", self, self.commonStrings.INIT)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3((J.jstr(InputAutomationData.NAME) + J.jstrs(" Node Has No Children")), self, "Contructor")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_1(abeClientInformation):
    while true:
        self.logUtil.putF_3((J.jstrs("Name: ") + J.jstrs(getName_0())), self, self.commonStrings.INIT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstrs("ClassName: ") + J.jstrs(self.className)), self, self.commonStrings.INIT)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setInputAutomationModuleInterface_1(AbeFactory.getInstance_0().getInstance_0().getInstance_2(abeClientInformation, getClassName_0()))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.INIT, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toDomNode_1(document):
    var node = document.createElement_1(InputAutomationModuleData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var classNameNode = ModDomHelper.createTextNode_3(document, DynamicObjectData.NAME, getClassName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(classNameNode)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func getName_0():
    return self.name

func setName_1(name):
    self.logUtil.putF_3((J.jstrs("Name: ") + J.jstrs(name)), self, "setName")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.name = name

func getClassName_0():
    return self.className

func setClassName_1(className):
    self.logUtil.putF_3((J.jstrs("ClassName : ") + J.jstrs(className)), self, "setClassName")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.className = className

func getInputAutomationModuleInterface_0():
    return self.inputAutomationModuleInterface

func setInputAutomationModuleInterface_1(inputAutomationModuleInterface):
    self.logUtil.putF_3((J.jstrs("InputAutomationModuleFactoryInterface : ") + J.jstr(inputAutomationModuleInterface)), self, "setInputAutomationModuleInterface")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationModuleInterface = inputAutomationModuleInterface
    setName_1(self.inputAutomationModuleInterface.getName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

