# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.actions.script.condition.processors.output
class_name ImageActionScriptOutputJPanel
extends JPanel

const jinterfaces_ImageActionScriptOutputJPanel = " "
const jclassname_ImageActionScriptOutputJPanel = "org.allbinary.input.automation.module.actions.script.condition.processors.output.ImageActionScriptOutputJPanel"
var logUtil = null
var commonStrings = null
var capturedImageActionScriptOutputInterface = null
var capturedImageActionJButton = null
var capturedImageActionJDialog = null
var displayJCheckBox = null
var itemTypesJList = null
var jLabel1 = null
var jScrollPane1 = null
var okJButton = null
var saveJCheckBox = null
var titleJLabel = null

func jfields_ImageActionScriptOutputJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ImageActionScriptOutputJPanel_1(capturedImageActionScriptOutputInterface):
    super.jinit_JPanel_0()
    self.jfields_ImageActionScriptOutputJPanel()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.capturedImageActionScriptOutputInterface = capturedImageActionScriptOutputInterface
    set_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func set_0():
    setImageTypeJlistModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageTypes = self.capturedImageActionScriptOutputInterface.getImageTypes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var vector = imageTypes.getVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var selectedArray = J.jnewarray(vector.size_0(), 0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var imageType = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            var jtemp1 = index
            index = J.jint(index + 1)
            selectedArray[jtemp1] = imageType.getIndex_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemTypesJList.setSelectedIndices_1(selectedArray)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.capturedImageActionScriptOutputInterface.isSaved_0():
        self.saveJCheckBox.setSelected_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.capturedImageActionScriptOutputInterface.isSaved_0():
        self.displayJCheckBox.setSelected_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capturedImageActionScriptOutputInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func update_0():
    var anyType = self.itemTypesJList.getSelectedValues_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageTypes = ImageTypes.valueOf_1(anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capturedImageActionScriptOutputInterface.setImageTypes_1(imageTypes)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.saveJCheckBox.isSelected_0():
        self.capturedImageActionScriptOutputInterface.setSaved_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.capturedImageActionScriptOutputInterface.setSaved_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    if self.displayJCheckBox.isSelected_0():
        self.capturedImageActionScriptOutputInterface.setDisplay_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.capturedImageActionScriptOutputInterface.setDisplay_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capturedImageActionScriptOutputInterface.log_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setImageTypeJlistModel_0():
    var defaultListModel = DefaultListModel.new().jinit_DefaultListModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var vector = InputImageType.getAllAsVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var imageType = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            defaultListModel.addElement_1(imageType.getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemTypesJList.setModel_1(defaultListModel)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getCapturedImageActionJDialog_0():
    return self.capturedImageActionJDialog

func setCapturedImageActionJDialog_1(capturedImageActionJDialog):
    self.capturedImageActionJDialog = capturedImageActionJDialog

func initComponents_0():
    self.capturedImageActionJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.displayJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jScrollPane1 = JScrollPane.new().jinit_JScrollPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemTypesJList = JList.new().jinit_JList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capturedImageActionJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capturedImageActionJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(250, 250))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel.setText_1("Image Output Options")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.setText_1("OK")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.addActionListener_1(ImageActionScriptOutputJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJCheckBox.setText_1("Save To File")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJCheckBox.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.displayJCheckBox.setText_1("Display")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.displayJCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.displayJCheckBox.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.displayJCheckBox.addActionListener_1(ImageActionScriptOutputJPanel.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.itemTypesJList.setModel_1(ImageActionScriptOutputJPanel.JAnon3.jnew(self).jinit_AbstractListModel_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jScrollPane1.setViewportView_1(self.itemTypesJList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var capturedImageActionJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.capturedImageActionJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capturedImageActionJDialog.getContentPane_0().setLayout_1(capturedImageActionJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    capturedImageActionJDialogLayout.setHorizontalGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(61, 61, 61).addComponent_1(self.titleJLabel)).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.displayJCheckBox).addComponent_2(self.saveJCheckBox, GroupLayout.Alignment.TRAILING)).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addGap_3(84, 84, 84).addComponent_1(self.okJButton)))).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_4(self.jScrollPane1, GroupLayout.DEFAULT_SIZE, 216, Short.MAX_VALUE))).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    capturedImageActionJDialogLayout.setVerticalGroup_1(capturedImageActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(capturedImageActionJDialogLayout.createSequentialGroup_0().addComponent_1(self.titleJLabel).addGap_3(5, 5, 5).addComponent_4(self.jScrollPane1, GroupLayout.DEFAULT_SIZE, 105, Short.MAX_VALUE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.saveJCheckBox).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.displayJCheckBox).addGap_3(9, 9, 9).addComponent_1(self.okJButton).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMinimumSize_1(Dimension.new().jinit_Dimension_2(100, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capturedImageActionJButton.setText_1("Edit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.capturedImageActionJButton.addActionListener_1(ImageActionScriptOutputJPanel.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Capture Image:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.jLabel1).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE).addComponent_1(self.capturedImageActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_1(self.capturedImageActionJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func displayJCheckBoxActionPerformed_1(evt):
    pass

func okJButtonActionPerformed_1(evt):
    update_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    getCapturedImageActionJDialog_0().setVisible_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

func capturedImageActionJButtonActionPerformed_1(evt):
    getCapturedImageActionJDialog_0().setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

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
        jouter.okJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends ActionListener:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func actionPerformed_1(evt):
        jouter.displayJCheckBoxActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon3 extends AbstractListModel:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        self.strings = ["Item 1", "Item 2", "Item 3", "Item 4", "Item 5"]
        return self
    var strings = null
    
    func getSize_0():
        return J.jlen(self.strings)
    
    func getElementAt_1(i):
        return self.strings[i]

class JAnon4 extends ActionListener:
    const jinterfaces_JAnon4 = " "
    const jclassname_JAnon4 = "JAnon4"
    var jouter = null
    static func jnew(o):
        var r = JAnon4.new()
        r.jouter = o
        return r
    func jfields_JAnon4():
        return self
    
    func actionPerformed_1(evt):
        jouter.capturedImageActionJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

