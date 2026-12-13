# Generated Code Do Not Modify
# package org.allbinary.gui.dialog
class_name ExitCloseListener
extends JObject

const jinterfaces_ExitCloseListener = " CloseJDialogListenerInterface "
const jclassname_ExitCloseListener = "org.allbinary.gui.dialog.ExitCloseListener"

func jfields_ExitCloseListener():
    return self

func jinit_ExitCloseListener_0():
    super.jinit_JObject_0()
    self.jfields_ExitCloseListener()
    pass
    return self

func onClose_0():
    System.exit_1((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

