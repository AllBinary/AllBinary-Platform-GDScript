# Generated Code Do Not Modify
# package org.allbinary.gui.dialog
class_name FileJDialog
extends JDialog

const jinterfaces_FileJDialog = " "
const jclassname_FileJDialog = "org.allbinary.gui.dialog.FileJDialog"
var logUtil = null
var finishedListenerInterface = null
var jFileChooser1 = null

func jfields_FileJDialog():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_FileJDialog_0():
    super.jinit_JDialog_0()
    self.jfields_FileJDialog()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getJFileChooser1_0().setMultiSelectionEnabled_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_FileJDialog_2(parent, modal):
    super.jinit_JDialog_2(parent, modal)
    self.jfields_FileJDialog()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getJFileChooser1_0().setMultiSelectionEnabled_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addFinishedListener_1(finishedListenerInterface):
    self.finishedListenerInterface = finishedListenerInterface

func initComponents_0():
    self.jFileChooser1 = JFileChooser.new().jinit_JFileChooser_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setDefaultCloseOperation_1(WindowConstants.DISPOSE_ON_CLOSE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jFileChooser1.addActionListener_1(FileJDialog.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getContentPane_0().setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_2(org.jdesktop.layout.GroupLayout.TRAILING, layout.createSequentialGroup_0().addContainerGap_2(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).add_4(self.jFileChooser1, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(layout.createSequentialGroup_0().addContainerGap_0().add_4(self.jFileChooser1, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 357, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).addContainerGap_2(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    pack_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func jFileChooser1ActionPerformed_1(evt):
    self.logUtil.putF_3((J.jstrs("Starting Action Command: ") + J.jstr(evt.getActionCommand_0())), self, "ActionPerformed")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var files = getJFileChooser1_0().getSelectedFiles_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(evt.getActionCommand_0(), getJFileChooser1_0().CANCEL_SELECTION):
        setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(evt.getActionCommand_0(), getJFileChooser1_0().APPROVE_SELECTION):
        if ((files != null) and (J.jlen(files) > 0)):
            self.finishedListenerInterface.onFiles_1(files)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func main_1(args):
    EventQueue.invokeLater_1(FileJDialog.JAnon2.jnew(null).jinit_ARunnable_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getJFileChooser1_0():
    return self.jFileChooser1

func setJFileChooser1_1(jFileChooser1):
    self.jFileChooser1 = jFileChooser1

class JAnon1 extends ActionListener:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func actionPerformed_1(evt):
        jouter.jFileChooser1ActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends ARunnable:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func run_0():
        FileJDialog.new().jinit_FileJDialog_2(JFrame.new().jinit_JFrame_0(), true).setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return

