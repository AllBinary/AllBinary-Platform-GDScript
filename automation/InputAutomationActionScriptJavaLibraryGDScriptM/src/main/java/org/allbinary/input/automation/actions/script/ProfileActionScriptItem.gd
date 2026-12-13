# Generated Code Do Not Modify
# package org.allbinary.input.automation.actions.script
class_name ProfileActionScriptItem
extends DefaultMutableTreeNode

const jinterfaces_ProfileActionScriptItem = " ProfileActionScriptItemInterface ActionListener "
const jclassname_ProfileActionScriptItem = "org.allbinary.input.automation.actions.script.ProfileActionScriptItem"
var logUtil = null
var commonStrings = null
var jPopupMenu = null
static var EDIT = "Edit"
static func jget_EDIT():
    return EDIT
static func jset_EDIT(value):
    EDIT = value
    return value
static var DELETE = "Delete"
static func jget_DELETE():
    return DELETE
static func jset_DELETE(value):
    DELETE = value
    return value
static var NEW_CONDITION = "New Condition"
static func jget_NEW_CONDITION():
    return NEW_CONDITION
static func jset_NEW_CONDITION(value):
    NEW_CONDITION = value
    return value
static var NEW_INPUT = "New Input"
static func jget_NEW_INPUT():
    return NEW_INPUT
static func jset_NEW_INPUT(value):
    NEW_INPUT = value
    return value
static var NEW_OUTPUT = "New Output"
static func jget_NEW_OUTPUT():
    return NEW_OUTPUT
static func jset_NEW_OUTPUT(value):
    NEW_OUTPUT = value
    return value
static var NEW_COLOR_AT = "Color At"
static func jget_NEW_COLOR_AT():
    return NEW_COLOR_AT
static func jset_NEW_COLOR_AT(value):
    NEW_COLOR_AT = value
    return value
static var NEW_TIME_INTERVAL = "Time Interval"
static func jget_NEW_TIME_INTERVAL():
    return NEW_TIME_INTERVAL
static func jset_NEW_TIME_INTERVAL(value):
    NEW_TIME_INTERVAL = value
    return value
static var NEW_ALWAYS = "Always On/Off"
static func jget_NEW_ALWAYS():
    return NEW_ALWAYS
static func jset_NEW_ALWAYS(value):
    NEW_ALWAYS = value
    return value
static var NEW_KEY_INPUT = "Key"
static func jget_NEW_KEY_INPUT():
    return NEW_KEY_INPUT
static func jset_NEW_KEY_INPUT(value):
    NEW_KEY_INPUT = value
    return value
static var NEW_MOUSE_INPUT = "Mouse"
static func jget_NEW_MOUSE_INPUT():
    return NEW_MOUSE_INPUT
static func jset_NEW_MOUSE_INPUT(value):
    NEW_MOUSE_INPUT = value
    return value
static var NEW_JOYSTICK_INPUT = "Joystick"
static func jget_NEW_JOYSTICK_INPUT():
    return NEW_JOYSTICK_INPUT
static func jset_NEW_JOYSTICK_INPUT(value):
    NEW_JOYSTICK_INPUT = value
    return value
static var NEW_IMAGE_OUTPUT = "Image"
static func jget_NEW_IMAGE_OUTPUT():
    return NEW_IMAGE_OUTPUT
static func jset_NEW_IMAGE_OUTPUT(value):
    NEW_IMAGE_OUTPUT = value
    return value

func jfields_ProfileActionScriptItem():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ProfileActionScriptItem_2(label, node):
    super.jinit_DefaultMutableTreeNode_1(label)
    self.jfields_ProfileActionScriptItem()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs("Label: ") + J.jstrs(label)), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ProfileActionScriptItem_1(label):
    super.jinit_DefaultMutableTreeNode_1(label)
    self.jfields_ProfileActionScriptItem()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs("Label: ") + J.jstrs(label)), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    setJPopupMenu_1(JPopupMenu.new().jinit_JPopupMenu_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jMenuItemEdit = JMenuItem.new().jinit_JMenuItem_1(ProfileActionScriptItem.EDIT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jMenuItemDelete = JMenuItem.new().jinit_JMenuItem_1(ProfileActionScriptItem.DELETE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jMenuItemEdit.addActionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jMenuItemDelete.addActionListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getJPopupMenu_0().add_1(jMenuItemEdit)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getJPopupMenu_0().add_1(jMenuItemDelete)
    if JThrowable.any_pending and JThrowable.pending != null: return

func process_1(frame):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func getJPopupMenu_0():
    return self.jPopupMenu

func showDialog_0():
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func actionPerformed_1(actionEvent):
    if (J.d_compareTo_1(actionEvent.getActionCommand_0(), ProfileActionScriptItem.EDIT) == 0):
        showDialog_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setJPopupMenu_1(jPopupMenu):
    self.jPopupMenu = jPopupMenu

