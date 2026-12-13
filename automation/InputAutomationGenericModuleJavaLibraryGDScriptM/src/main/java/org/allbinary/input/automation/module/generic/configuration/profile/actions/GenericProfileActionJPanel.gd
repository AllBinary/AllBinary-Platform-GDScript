# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
class_name GenericProfileActionJPanel
extends JPanel

const jinterfaces_GenericProfileActionJPanel = " "
const jclassname_GenericProfileActionJPanel = "org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActionJPanel"
var logUtil = null
var genericProfileAction = null
var genericProfileActionScriptJPanel = null
var blankProfileActionScriptJPanel = null
var genericProfileActionScriptJScrollPane = null
var ifJLabel = null
var newAlwaysJButton = null
var newColorAtJButton = null
var newTimeIntervalJButton = null

func jfields_GenericProfileActionJPanel():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_GenericProfileActionJPanel_0():
    super.jinit_JPanel_0()
    self.jfields_GenericProfileActionJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateProfileActionUI_0():
    self.blankProfileActionScriptJPanel.removeAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var genericProfileActionScriptJPanel = GenericProfileActionScriptJPanel.new().jinit_GenericProfileActionScriptJPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    JTreeInterfaceFactory.getInstance_0().set_1(genericProfileActionScriptJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setGenericProfileActionScriptJPanel_1(genericProfileActionScriptJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getGenericProfileActionScriptJPanel_0().setGenericProfileActionScript_1(getGenericProfileAction_0().getGenericProfileActionScript_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getGenericProfileActionScriptJPanel_0().updateJTree_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = self.blankProfileActionScriptJPanel.getLayout_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 395, Short.MAX_VALUE).addComponent_4(getGenericProfileActionScriptJPanel_0(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 256, Short.MAX_VALUE).addComponent_4(getGenericProfileActionScriptJPanel_0(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3("Updated UI", self, "updateUI")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getGenericProfileAction_0():
    return self.genericProfileAction

func setGenericProfileAction_1(genericProfileAction):
    self.genericProfileAction = genericProfileAction

func getGenericProfileActionScriptJPanel_0():
    return self.genericProfileActionScriptJPanel

func setGenericProfileActionScriptJPanel_1(genericProfileActionScriptJPanel):
    self.genericProfileActionScriptJPanel = genericProfileActionScriptJPanel

func initComponents_0():
    self.genericProfileActionScriptJScrollPane = JScrollPane.new().jinit_JScrollPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blankProfileActionScriptJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.ifJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newColorAtJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newTimeIntervalJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newAlwaysJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMinimumSize_1(Dimension.new().jinit_Dimension_2(440, 275))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setPreferredSize_1(Dimension.new().jinit_Dimension_2(440, 275))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionScriptJScrollPane.setPreferredSize_1(Dimension.new().jinit_Dimension_2(474, 270))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blankProfileActionScriptJPanel.setMinimumSize_1(Dimension.new().jinit_Dimension_2(400, 200))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var blankProfileActionScriptJPanelLayout = GroupLayout.new().jinit_GroupLayout_1(self.blankProfileActionScriptJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blankProfileActionScriptJPanel.setLayout_1(blankProfileActionScriptJPanelLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    blankProfileActionScriptJPanelLayout.setHorizontalGroup_1(blankProfileActionScriptJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 9996, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    blankProfileActionScriptJPanelLayout.setVerticalGroup_1(blankProfileActionScriptJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 9967, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfileActionScriptJScrollPane.setViewportView_1(self.blankProfileActionScriptJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.ifJLabel.setText_1("Conditions:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newColorAtJButton.setText_1("Color Range At")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newColorAtJButton.addActionListener_1(GenericProfileActionJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newTimeIntervalJButton.setText_1("Time Interval")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newTimeIntervalJButton.addActionListener_1(GenericProfileActionJPanel.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newAlwaysJButton.setText_1("Always On/Off")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newAlwaysJButton.addActionListener_1(GenericProfileActionJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_1(self.ifJLabel).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.newColorAtJButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.newTimeIntervalJButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.newAlwaysJButton).addContainerGap_2(61, Short.MAX_VALUE)).addComponent_4(self.genericProfileActionScriptJScrollPane, GroupLayout.DEFAULT_SIZE, 440, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_4(self.ifJLabel, GroupLayout.PREFERRED_SIZE, 14, GroupLayout.PREFERRED_SIZE).addComponent_1(self.newColorAtJButton).addComponent_1(self.newTimeIntervalJButton).addComponent_1(self.newAlwaysJButton)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.genericProfileActionScriptJScrollPane, GroupLayout.DEFAULT_SIZE, 246, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

func newTimeIntervalJButtonActionPerformed_1(evt):
    self.logUtil.putF_3("New Time Interval Action Condition", self, "newTimeIntervalJButtonActionPerformed")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(TimeIntervalActionScriptCondition.new().jinit_TimeIntervalActionScriptCondition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateProfileActionUI_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func newAlwaysJButtonActionPerformed_1(evt):
    self.logUtil.putF_3("New EveryTime Action Condition", self, "newEveryTimeJButtonActionPerformed")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(AlwaysActionScriptCondition.new().jinit_AlwaysActionScriptCondition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateProfileActionUI_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func newColorAtJButtonActionPerformed_1(evt):
    self.logUtil.putF_3("New Color At Action Condition", self, "newColorAtJButtonActionPerformed")
    if JThrowable.any_pending and JThrowable.pending != null: return
    getGenericProfileAction_0().getGenericProfileActionScript_0().addCondition_1(ColorAtActionScriptCondition.new().jinit_ColorAtActionScriptCondition_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    updateProfileActionUI_0()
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
        jouter.newColorAtJButtonActionPerformed_1(evt)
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
        jouter.newTimeIntervalJButtonActionPerformed_1(evt)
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
        jouter.newAlwaysJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

