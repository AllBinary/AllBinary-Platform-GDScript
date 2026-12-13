# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script.condition
class_name BasicProfileActionScriptCondition
extends ProfileActionScriptItem

const jinterfaces_BasicProfileActionScriptCondition = " ProfileActionScriptConditionInterface "
const jclassname_BasicProfileActionScriptCondition = "org.allbinary.input.automation.actions.script.condition.BasicProfileActionScriptCondition"
var logUtil = null
var profileActionProcessorInterfaceVector = null
var profileActionConditionInterfaceVector = null

func jfields_BasicProfileActionScriptCondition():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_BasicProfileActionScriptCondition_2(label, node):
    super.jinit_ProfileActionScriptItem_2(label, node)
    self.jfields_BasicProfileActionScriptCondition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var nodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var actionItemNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return self
            if J.jsame(actionItemNode.getNodeType_0(), JNode.ELEMENT_NODE):
                if (J.d_compareTo_1(actionItemNode.getNodeName_0(), GenericProfileActionScriptConditionData.NAME) == 0):
                    addCondition_1(ProfileActionScriptConditionFactory.getInstance_1(actionItemNode))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(actionItemNode.getNodeName_0(), GenericProfileActionScriptInputData.NAME) == 0):
                    addProcessor_1(ProfileActionScriptInputFactory.getInstance_1(actionItemNode))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                elif (J.d_compareTo_1(actionItemNode.getNodeName_0(), GenericProfileActionScriptOutputData.NAME) == 0):
                    addProcessor_1(ProfileActionScriptOutputFactory.getInstance_1(actionItemNode))
                    if JThrowable.any_pending and JThrowable.pending != null: return self
                if JThrowable.any_pending and JThrowable.pending != null: return self
            if JThrowable.any_pending and JThrowable.pending != null: return self
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addProcessorNodes_1(node):
    var nodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < nodeList.getLength_0()):
            var processorActionItemNode = nodeList.item_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            if (J.d_compareTo_1(processorActionItemNode.getNodeName_0(), GenericProfileActionScriptInputData.NAME) == 0):
                addProcessor_1(ProfileActionScriptInputFactory.getInstance_1(processorActionItemNode))
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif (J.d_compareTo_1(processorActionItemNode.getNodeName_0(), GenericProfileActionScriptOutputData.NAME) == 0):
                addProcessor_1(ProfileActionScriptOutputFactory.getInstance_1(processorActionItemNode))
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func jinit_BasicProfileActionScriptCondition_1(label):
    super.jinit_ProfileActionScriptItem_1(label)
    self.jfields_BasicProfileActionScriptCondition()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    setProfileActionProcessorInterfaceVector_1(BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    setProfileActionConditionInterfaceVector_1(BasicArrayListD.new().jinit_BasicArrayListD_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getJPopupMenu_0().add_1(getConditionJPopupMenu_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getJPopupMenu_0().add_1(getInputJPopupMenu_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getJPopupMenu_0().add_1(getOutputJPopupMenu_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getConditionJPopupMenu_0():
    var jMenu = JMenu.new().jinit_JMenu_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_CONDITION"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var jMenuItemColorAt = JMenuItem.new().jinit_JMenuItem_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_COLOR_AT"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var jMenuItemAlways = JMenuItem.new().jinit_JMenuItem_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_ALWAYS"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var jMenuItemTimeInterval = JMenuItem.new().jinit_JMenuItem_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_TIME_INTERVAL"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenuItemColorAt.addActionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenuItemAlways.addActionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenuItemTimeInterval.addActionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenu.add_1(jMenuItemColorAt)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenu.add_1(jMenuItemAlways)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenu.add_1(jMenuItemTimeInterval)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return jMenu

func getInputJPopupMenu_0():
    var jMenu = JMenu.new().jinit_JMenu_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_INPUT"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var jMenuItemKey = JMenuItem.new().jinit_JMenuItem_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_KEY_INPUT"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var jMenuItemMouse = JMenuItem.new().jinit_JMenuItem_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_MOUSE_INPUT"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var jMenuItemJoystick = JMenuItem.new().jinit_JMenuItem_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_JOYSTICK_INPUT"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenuItemKey.addActionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenuItemMouse.addActionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenuItemJoystick.addActionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenu.add_1(jMenuItemKey)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenu.add_1(jMenuItemMouse)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenu.add_1(jMenuItemJoystick)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return jMenu

func getOutputJPopupMenu_0():
    var jMenu = JMenu.new().jinit_JMenu_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_OUTPUT"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var jMenuItemImage = JMenuItem.new().jinit_JMenuItem_1(J.jstaticof(BasicProfileActionScriptCondition, "NEW_IMAGE_OUTPUT"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenuItemImage.addActionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    jMenu.add_1(jMenuItemImage)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return jMenu

func addProcessor_1(profileActionProcessorInterface):
    self.logUtil.putF_3(self.commonStrings.START, self, "addInput")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getProfileActionProcessorInterfaceVector_0().add_1(profileActionProcessorInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(profileActionProcessorInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeProcessor_1(profileActionProcessorInterface):
    self.logUtil.putF_3(self.commonStrings.START, self, "removeInput")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getProfileActionProcessorInterfaceVector_0().remove_1(profileActionProcessorInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    remove_1(profileActionProcessorInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func removeCondition_1(profileActionScriptNodeInterface):
    self.logUtil.putF_3(self.commonStrings.START, self, "removeCondition")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getProfileActionConditionInterfaceVector_0().remove_1(profileActionScriptNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    remove_1(profileActionScriptNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func addCondition_1(profileActionScriptNodeInterface):
    self.logUtil.putF_3(self.commonStrings.START, self, "addCondition")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getProfileActionConditionInterfaceVector_0().add_1(profileActionScriptNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(profileActionScriptNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func toXmlNode_1(document):
    var node = document.createElement_1(GenericProfileActionScriptConditionData.NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var profileActionConditionInterfaceVector = getProfileActionConditionInterfaceVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size = profileActionConditionInterfaceVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size):
            var profileActionConditionInterface = profileActionConditionInterfaceVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(profileActionConditionInterface.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var profileActionProcessorInterfaceVector = getProfileActionProcessorInterfaceVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var size2 = profileActionProcessorInterfaceVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if true:
        var index = 0
        while (index < size2):
            var profileActionProcessorInterface = profileActionProcessorInterfaceVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            node.appendChild_1(profileActionProcessorInterface.toXmlNode_1(document))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func getProfileActionConditionInterfaceVector_0():
    return self.profileActionConditionInterfaceVector

func setProfileActionConditionInterfaceVector_1(profileActionConditionInterfaceVector):
    self.profileActionConditionInterfaceVector = profileActionConditionInterfaceVector

func actionPerformed_1(actionEvent):
    while true:
        super.actionPerformed_1(actionEvent)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.d_compareTo_1(actionEvent.getActionCommand_0(), J.jstaticof(BasicProfileActionScriptCondition, "DELETE")) == 0):
            if J.jinstanceof(getParent_0(), "ProfileActionScriptNodeInterface"):
                var profileActionScriptNodeInterface = getParent_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                profileActionScriptNodeInterface.removeCondition_1(self)
                if JThrowable.any_pending and JThrowable.pending != null: break
                JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().updateJTree_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.d_compareTo_1(actionEvent.getActionCommand_0(), J.jstaticof(BasicProfileActionScriptCondition, "NEW_COLOR_AT")) == 0):
            addCondition_1(ColorAtActionScriptCondition.new().jinit_ColorAtActionScriptCondition_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            updateTree_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.d_compareTo_1(actionEvent.getActionCommand_0(), J.jstaticof(BasicProfileActionScriptCondition, "NEW_ALWAYS")) == 0):
            addCondition_1(AlwaysActionScriptCondition.new().jinit_AlwaysActionScriptCondition_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            updateTree_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.d_compareTo_1(actionEvent.getActionCommand_0(), J.jstaticof(BasicProfileActionScriptCondition, "NEW_TIME_INTERVAL")) == 0):
            addCondition_1(TimeIntervalActionScriptCondition.new().jinit_TimeIntervalActionScriptCondition_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            updateTree_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.d_compareTo_1(actionEvent.getActionCommand_0(), J.jstaticof(BasicProfileActionScriptCondition, "NEW_KEY_INPUT")) == 0):
            addProcessor_1(KeyboardActionScriptInput.new().jinit_KeyboardActionScriptInput_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            updateTree_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.d_compareTo_1(actionEvent.getActionCommand_0(), J.jstaticof(BasicProfileActionScriptCondition, "NEW_MOUSE_INPUT")) == 0):
            addProcessor_1(MouseActionScriptInput.new().jinit_MouseActionScriptInput_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            updateTree_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        elif (J.d_compareTo_1(actionEvent.getActionCommand_0(), J.jstaticof(BasicProfileActionScriptCondition, "NEW_IMAGE_OUTPUT")) == 0):
            addProcessor_1(ImageActionScriptOutput.new().jinit_ImageActionScriptOutput_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            updateTree_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4("Error", self, "actionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getProfileActionProcessorInterfaceVector_0():
    return self.profileActionProcessorInterfaceVector

func setProfileActionProcessorInterfaceVector_1(profileActionProcessorInterfaceVector):
    self.profileActionProcessorInterfaceVector = profileActionProcessorInterfaceVector

func updateTree_0():
    JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().updateJTree_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var treePath = TreePath.new().jinit_TreePath_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    JTreeInterfaceFactory.getInstance_0().getJTreeInterface_0().getActionScriptJTree_0().expandPath_1(treePath)
    if JThrowable.any_pending and JThrowable.pending != null: return

func shouldProcess_1(frame):
    var profileActionConditionInterfaceVector = getProfileActionConditionInterfaceVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var size = profileActionConditionInterfaceVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if true:
        var index = 0
        while (index < size):
            var profileActionScriptConditionInterface = profileActionConditionInterfaceVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            if (not profileActionScriptConditionInterface.shouldProcess_1(frame)):
                return false
            if JThrowable.any_pending and JThrowable.pending != null: return false
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return true

func process_1(frame):
    self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Start - Processing ").appendint_1(getProfileActionProcessorInterfaceVector_0().size_0()).append_1(" inputs")), self, self.commonStrings.PROCESS)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var profileActionProcessorInterfaceVector = getProfileActionProcessorInterfaceVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = profileActionProcessorInterfaceVector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var profileActionScriptProcessorInterface = profileActionProcessorInterfaceVector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            profileActionScriptProcessorInterface.process_1(frame)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

