# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions.script
class_name ActionScriptItemJPanel
extends JPanel

const jinterfaces_ActionScriptItemJPanel = " "
const jclassname_ActionScriptItemJPanel = "org.allbinary.input.automation.module.generic.configuration.profile.actions.script.ActionScriptItemJPanel"
var childActionScriptConditionJPanel = null
var newActionScriptConditionJPanel = null
var newActionScriptInputJPanel = null
var removeJPanel = null
var scriptItemJPanel = null

func jfields_ActionScriptItemJPanel():
    return self

func jinit_ActionScriptItemJPanel_0():
    super.jinit_JPanel_0()
    self.jfields_ActionScriptItemJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getNewActionScriptInputJPanel_0():
    return self.newActionScriptInputJPanel

func setNewActionScriptInputJPanel_1(newActionScriptInputJPanel):
    self.newActionScriptInputJPanel = newActionScriptInputJPanel

func getRemoveJPanel_0():
    return self.removeJPanel

func setRemoveJPanel_1(removeJPanel):
    self.removeJPanel = removeJPanel

func getScriptItemJPanel_0():
    return self.scriptItemJPanel

func setScriptItemJPanel_1(scriptItemJPanel):
    self.scriptItemJPanel = scriptItemJPanel

func getNewActionScriptConditionJPanel_0():
    return self.newActionScriptConditionJPanel

func setNewActionScriptConditionJPanel_1(newActionScriptConditionJPanel):
    self.newActionScriptConditionJPanel = newActionScriptConditionJPanel

func getChildActionScriptConditionJPanel_0():
    return self.childActionScriptConditionJPanel

func setChildActionScriptConditionJPanel_1(childActionScriptConditionJPanel):
    self.childActionScriptConditionJPanel = childActionScriptConditionJPanel

func initComponents_0():
    self.newActionScriptInputJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.childActionScriptConditionJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newActionScriptConditionJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.scriptItemJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.removeJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newActionScriptInputJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var childActionScriptConditionJPanelLayout = GroupLayout.new().jinit_GroupLayout_1(self.childActionScriptConditionJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.childActionScriptConditionJPanel.setLayout_1(childActionScriptConditionJPanelLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    childActionScriptConditionJPanelLayout.setHorizontalGroup_1(childActionScriptConditionJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 229, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    childActionScriptConditionJPanelLayout.setVerticalGroup_1(childActionScriptConditionJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 8, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newActionScriptConditionJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.scriptItemJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.removeJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.removeJPanel.setMinimumSize_1(Dimension.new().jinit_Dimension_2(30, 20))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addComponent_4(self.scriptItemJPanel, GroupLayout.PREFERRED_SIZE, 167, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.removeJPanel, GroupLayout.DEFAULT_SIZE, 56, Short.MAX_VALUE)).addComponent_4(self.newActionScriptInputJPanel, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE).addComponent_4(self.newActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, 229, Short.MAX_VALUE).addComponent_4(self.childActionScriptConditionJPanel, GroupLayout.DEFAULT_SIZE, GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.scriptItemJPanel, GroupLayout.DEFAULT_SIZE, 31, Short.MAX_VALUE).addComponent_5(self.removeJPanel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 31, Short.MAX_VALUE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.childActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.newActionScriptConditionJPanel, GroupLayout.PREFERRED_SIZE, 28, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.newActionScriptInputJPanel, GroupLayout.PREFERRED_SIZE, 30, GroupLayout.PREFERRED_SIZE)))
    if JThrowable.any_pending and JThrowable.pending != null: return

