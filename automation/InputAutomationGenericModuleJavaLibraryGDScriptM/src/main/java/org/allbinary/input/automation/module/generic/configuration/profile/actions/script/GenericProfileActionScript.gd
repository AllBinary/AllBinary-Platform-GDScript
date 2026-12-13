# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
class_name GenericProfileActionScript
extends DefaultMutableTreeNode

const jinterfaces_GenericProfileActionScript = " ProfileActionScriptNodeInterface "
const jclassname_GenericProfileActionScript = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript"
var logUtil = null
var commonStrings = null
var genericProfileActionJPanel = null
var profileActionConditionInterfaceVector = null
static var NAME = "Root"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value

func jfields_GenericProfileActionScript():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_GenericProfileActionScript_2(genericProfileActionJPanel, node):
    super.jinit_DefaultMutableTreeNode_1(GenericProfileActionScript.NAME)
    self.jfields_GenericProfileActionScript()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.genericProfileActionJPanel = genericProfileActionJPanel
    setProfileActionConditionInterfaceVector_1(BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var actionScriptNode = DomSearchHelper.getNode_2(GenericProfileActionData.SCRIPT, node.getChildNodes_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (actionScriptNode != null):
        var nodeList = actionScriptNode.getChildNodes_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < nodeList.getLength_0()):
                var actionConditionNode = nodeList.item_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: return self
                if J.jsame(actionConditionNode.getNodeType_0(), JNode.ELEMENT_NODE):
                    addCondition_1(ProfileActionScriptConditionFactory.getInstance_1(actionConditionNode))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Profile Action Script Node Null"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_GenericProfileActionScript_1(genericProfileActionJPanel):
    super.jinit_DefaultMutableTreeNode_0()
    self.jfields_GenericProfileActionScript()
    self.genericProfileActionJPanel = genericProfileActionJPanel
    setProfileActionConditionInterfaceVector_1(BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addCondition_1(profileActionScriptNodeInterface):
    self.logUtil.putF_3(self.commonStrings.START, self, "addCondition")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getProfileActionConditionInterfaceVector_0().add_1(profileActionScriptNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(profileActionScriptNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeCondition_1(profileActionScriptNodeInterface):
    self.logUtil.putF_3(self.commonStrings.START, self, "removeCondition")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getProfileActionConditionInterfaceVector_0().remove_1(profileActionScriptNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    remove_1(profileActionScriptNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toHashMap_0():
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3((J.jstrs("HashMap: ") + J.jstrs(J.d_toString_0(hashMap))), self, "toHashMap()")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return hashMap

func getProfileActionConditionInterfaceVector_0():
    return self.profileActionConditionInterfaceVector

func setProfileActionConditionInterfaceVector_1(profileActionConditionInterfaceVector):
    self.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector

func toXmlNode_1(document):
    var node = document.createElement_1(GenericProfileActionData.SCRIPT)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var vector = getProfileActionConditionInterfaceVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var profileActionConditionInterface = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(profileActionConditionInterface.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

