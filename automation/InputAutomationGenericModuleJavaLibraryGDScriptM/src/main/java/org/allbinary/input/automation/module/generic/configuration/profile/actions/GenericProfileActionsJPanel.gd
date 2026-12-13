# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
class_name GenericProfileActionsJPanel
extends JPanel

const jinterfaces_GenericProfileActionsJPanel = " "
const jclassname_GenericProfileActionsJPanel = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionsJPanel"
var logUtil = null
var commonStrings = null
var genericProfileActions = null
var genericProfileActionJPanel = null
var blankGenericProfileActionJPanel = null
var deleteActionJButton = null
var genericProfileActionsJList = null
var genericProfileActionsJPanel = null
var genericProfileActionsJScrollPane = null
var newActionJButton = null
var newProfileActionJDialog = null
var newProfileActionJLabel = null
var newProfileActionJTextField = null
var okNewProfileActionJButton = null
var saveJButton = null

func jfields_GenericProfileActionsJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_GenericProfileActionsJPanel_0():
    super.jinit_JPanel_0()
    self.jfields_GenericProfileActionsJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.newProfileActionJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileActionJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okNewProfileActionJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileActionJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionsJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionsJScrollPane = JScrollPane.new().jinit_JScrollPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionsJList = JList.new().jinit_JList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newActionJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteActionJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blankGenericProfileActionJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileActionJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(250, 150))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileActionJDialog.setResizable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileActionJLabel.setText_1("New Action Name")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okNewProfileActionJButton.setText_1("Ok")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okNewProfileActionJButton.addActionListener_1(GenericProfileActionsJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var newProfileActionJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.newProfileActionJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileActionJDialog.getContentPane_0().setLayout_1(newProfileActionJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    newProfileActionJDialogLayout.setHorizontalGroup_1(newProfileActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(newProfileActionJDialogLayout.createSequentialGroup_0().addGroup_1(newProfileActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(93, 93, 93).addComponent_1(self.okNewProfileActionJButton)).addGroup_1(newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(75, 75, 75).addComponent_1(self.newProfileActionJLabel)).addGroup_1(newProfileActionJDialogLayout.createSequentialGroup_0().addGap_3(29, 29, 29).addComponent_4(self.newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, 178, GroupLayout.PREFERRED_SIZE))).addContainerGap_2(34, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    newProfileActionJDialogLayout.setVerticalGroup_1(newProfileActionJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_2(GroupLayout.Alignment.TRAILING, newProfileActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.newProfileActionJLabel).addGap_3(21, 21, 21).addComponent_4(self.newProfileActionJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_3(LayoutStyle.ComponentPlacement.RELATED, 20, Short.MAX_VALUE).addComponent_1(self.okNewProfileActionJButton).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionsJPanel.setPreferredSize_1(Dimension.new().jinit_Dimension_2(10000, 10000))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionsJList.addListSelectionListener_1(GenericProfileActionsJPanel.JAnon2.jnew(self).jinit_ListSelectionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionsJScrollPane.setViewportView_1(self.genericProfileActionsJList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newActionJButton.setText_1("New")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newActionJButton.addActionListener_1(GenericProfileActionsJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteActionJButton.setText_1("Delete")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteActionJButton.addActionListener_1(GenericProfileActionsJPanel.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJButton.setText_1("Save")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJButton.addActionListener_1(GenericProfileActionsJPanel.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blankGenericProfileActionJPanel.setMinimumSize_1(Dimension.new().jinit_Dimension_2(500, 300))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var blankGenericProfileActionJPanelLayout = GroupLayout.new().jinit_GroupLayout_1(self.blankGenericProfileActionJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blankGenericProfileActionJPanel.setLayout_1(blankGenericProfileActionJPanelLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    blankGenericProfileActionJPanelLayout.setHorizontalGroup_1(blankGenericProfileActionJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 500, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    blankGenericProfileActionJPanelLayout.setVerticalGroup_1(blankGenericProfileActionJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 296, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var genericProfileActionsJPanelLayout = GroupLayout.new().jinit_GroupLayout_1(self.genericProfileActionsJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionsJPanel.setLayout_1(genericProfileActionsJPanelLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    genericProfileActionsJPanelLayout.setHorizontalGroup_1(genericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_4(self.genericProfileActionsJScrollPane, GroupLayout.PREFERRED_SIZE, 95, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.blankGenericProfileActionJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)).addGroup_1(genericProfileActionsJPanelLayout.createSequentialGroup_0().addComponent_1(self.newActionJButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.deleteActionJButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.saveJButton).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    genericProfileActionsJPanelLayout.setVerticalGroup_1(genericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(genericProfileActionsJPanelLayout.createSequentialGroup_0().addGroup_1(genericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.newActionJButton).addComponent_1(self.deleteActionJButton).addComponent_1(self.saveJButton)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(genericProfileActionsJPanelLayout.createParallelGroup_2(GroupLayout.Alignment.LEADING, false).addComponent_4(self.blankGenericProfileActionJPanel, 0, 296, Short.MAX_VALUE).addComponent_4(self.genericProfileActionsJScrollPane, GroupLayout.DEFAULT_SIZE, 296, Short.MAX_VALUE)).addContainerGap_2(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(self.genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 596, GroupLayout.PREFERRED_SIZE).addContainerGap_2(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, 336, GroupLayout.PREFERRED_SIZE))
    if JThrowable.any_pending and JThrowable.pending != null: return

func setModel_0():
    var defaultListModelHelper = getGenericProfileActions_0().getDefaultListModelHelper_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (defaultListModelHelper.getListModel_0().getSize_0() > 0):
        self.genericProfileActionsJList.setModel_1(defaultListModelHelper.getListModel_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func saveJButtonActionPerformed_1(evt):
    while true:
        getGenericProfileActions_0().save_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "saveJButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateProfileActionUI_1(profileActionNameString):
    self.blankGenericProfileActionJPanel.removeAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (profileActionNameString != null):
        var genericProfileAction = getGenericProfileActions_0().getAction_1(profileActionNameString)
        if JThrowable.any_pending and JThrowable.pending != null: return
        setGenericProfileActionJPanel_1(GenericProfileActionJPanel.new().jinit_GenericProfileActionJPanel_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        getGenericProfileActionJPanel_0().setGenericProfileAction_1(genericProfileAction)
        if JThrowable.any_pending and JThrowable.pending != null: return
        getGenericProfileActionJPanel_0().updateProfileActionUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var layout = self.blankGenericProfileActionJPanel.getLayout_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 395, Short.MAX_VALUE).addComponent_4(getGenericProfileActionJPanel_0(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
        if JThrowable.any_pending and JThrowable.pending != null: return
        layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 256, Short.MAX_VALUE).addComponent_4(getGenericProfileActionJPanel_0(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3("Setting Configuration Profile Actions JPanel", self, "genericProfileActionsJListValueChanged")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func genericProfileActionsJListValueChanged_1(evt):
    while true:
        var profileActionNameString = self.genericProfileActionsJList.getSelectedValue_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateProfileActionUI_1(profileActionNameString)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "genericProfileActionsJListValueChanged", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func okNewProfileActionJButtonActionPerformed_1(evt):
    while true:
        var newActionName = self.newProfileActionJTextField.getText_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        getGenericProfileActions_0().add_1(newActionName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        setModel_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.genericProfileActionsJList.setSelectedValue_2(newActionName, true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.newProfileActionJDialog.setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateProfileActionUI_1(newActionName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "okNewProfileActionJButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func deleteActionJButtonActionPerformed_1(evt):
    while true:
        var anyType = self.genericProfileActionsJList.getSelectedValues_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(anyType)):
                var nextSelectedValueString = anyType[index]
                getGenericProfileActions_0().remove_1(nextSelectedValueString)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        selectFirstElement_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "deleteActionJButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func selectFirstElement_0():
    setModel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.genericProfileActionsJList.getModel_0().getSize_0() > 0):
        self.genericProfileActionsJList.setSelectedValue_2(self.genericProfileActionsJList.getModel_0().getElementAt_1(0), true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateProfileActionUI_1(self.genericProfileActionsJList.getModel_0().getElementAt_1(0))
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.blankGenericProfileActionJPanel.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.blankGenericProfileActionJPanel.repaint_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGenericProfileActionJPanel_0():
    return self.genericProfileActionJPanel

func setGenericProfileActionJPanel_1(genericProfileActionJPanel):
    self.genericProfileActionJPanel = genericProfileActionJPanel

func getGenericProfileActions_0():
    return self.genericProfileActions

func setGenericProfileActions_1(genericProfileActions):
    self.genericProfileActions = genericProfileActions

func newActionJButtonActionPerformed_1(evt):
    self.newProfileActionJDialog.setVisible_1(true)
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
        jouter.okNewProfileActionJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends ListSelectionListener:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func valueChanged_1(evt):
        jouter.genericProfileActionsJListValueChanged_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon3 extends ActionListener:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        return self
    
    func actionPerformed_1(evt):
        jouter.newActionJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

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
        jouter.deleteActionJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon5 extends ActionListener:
    const jinterfaces_JAnon5 = " "
    const jclassname_JAnon5 = "JAnon5"
    var jouter = null
    static func jnew(o):
        var r = JAnon5.new()
        r.jouter = o
        return r
    func jfields_JAnon5():
        return self
    
    func actionPerformed_1(evt):
        jouter.saveJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

