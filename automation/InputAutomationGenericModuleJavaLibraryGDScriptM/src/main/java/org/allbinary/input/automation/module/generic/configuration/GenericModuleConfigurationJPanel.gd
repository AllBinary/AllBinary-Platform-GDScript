# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration
class_name GenericModuleConfigurationJPanel
extends JPanel

const jinterfaces_GenericModuleConfigurationJPanel = " GenericModuleConfigurationInterface "
const jclassname_GenericModuleConfigurationJPanel = "org.allbinary.input.automation.module.generic.configuration.GenericModuleConfigurationJPanel"
var logUtil = null
var stringUtil = null
var commonStrings = null
var genericProfiles = null
var selectedGenericProfile = null
var blankGenericProfileActionsJPanel = null
var buttonGroup2 = null
var captureComparisonJCheckBox = null
var captureMotionAnalysisJCheckBox = null
var deleteProfileJButton = null
var genericJTabbedPane = null
var genericProfilesJList = null
var genericProfilesJPanel = null
var genericProfilesJScrollPane = null
var jLabel1 = null
var jLabel2 = null
var jLabel3 = null
var jPanel1 = null
var newProfileJButton = null
var newProfileJDialog = null
var newProfileNameJLabel = null
var newProfileNameJTextField = null
var okNewProfileJButton = null
var savedCaptureJRadioButton = null
var screenCaptureJRadioButton = null

func jfields_GenericModuleConfigurationJPanel():
    self.logUtil = LogUtil.getInstance_0()
    self.stringUtil = StringUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_GenericModuleConfigurationJPanel_0():
    super.jinit_JPanel_0()
    self.jfields_GenericModuleConfigurationJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setGenericProfiles_1(GenericProfiles.new().jinit_GenericProfiles_1(GenericProfiles.DEFAULT_FILE))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    selectFirstElement_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.newProfileJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okNewProfileJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileNameJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileNameJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.buttonGroup2 = JButtonGroup.new().jinit_JButtonGroup_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericJTabbedPane = JTabbedPane.new().jinit_JTabbedPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfilesJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfilesJScrollPane = JScrollPane.new().jinit_JScrollPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfilesJList = JList.new().jinit_JList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteProfileJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.screenCaptureJRadioButton = JRadioButton.new().jinit_JRadioButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.savedCaptureJRadioButton = JRadioButton.new().jinit_JRadioButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureMotionAnalysisJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureComparisonJCheckBox = JCheckBox.new().jinit_JCheckBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blankGenericProfileActionsJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(250, 150))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileJDialog.setResizable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okNewProfileJButton.setText_1("Ok")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okNewProfileJButton.addActionListener_1(GenericModuleConfigurationJPanel.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileNameJLabel.setText_1("New Profile Name")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var newProfileJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.newProfileJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileJDialog.getContentPane_0().setLayout_1(newProfileJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    newProfileJDialogLayout.setHorizontalGroup_1(newProfileJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGroup_1(newProfileJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGap_3(80, 80, 80).addComponent_1(self.newProfileNameJLabel)).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGap_3(30, 30, 30).addComponent_4(self.newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, 180, GroupLayout.PREFERRED_SIZE)).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGap_3(100, 100, 100).addComponent_1(self.okNewProfileJButton))).addContainerGap_2(35, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    newProfileJDialogLayout.setVerticalGroup_1(newProfileJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(newProfileJDialogLayout.createSequentialGroup_0().addGap_3(10, 10, 10).addComponent_1(self.newProfileNameJLabel).addGap_3(16, 16, 16).addComponent_4(self.newProfileNameJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addGap_3(20, 20, 20).addComponent_1(self.okNewProfileJButton)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMinimumSize_1(Dimension.new().jinit_Dimension_2(400, 300))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setPreferredSize_1(Dimension.new().jinit_Dimension_2(700, 700))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericJTabbedPane.setToolTipText_1(self.stringUtil.EMPTY_STRING)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericJTabbedPane.setMinimumSize_1(Dimension.new().jinit_Dimension_2(800, 600))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfilesJPanel.setMinimumSize_1(Dimension.new().jinit_Dimension_2(400, 300))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfilesJPanel.setPreferredSize_1(Dimension.new().jinit_Dimension_2(0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfilesJList.addListSelectionListener_1(GenericModuleConfigurationJPanel.JAnon2.jnew(self).jinit_ListSelectionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfilesJScrollPane.setViewportView_1(self.genericProfilesJList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileJButton.setText_1("New")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileJButton.setToolTipText_1("Creates a new profile")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newProfileJButton.addActionListener_1(GenericModuleConfigurationJPanel.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteProfileJButton.setText_1("Delete")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteProfileJButton.setToolTipText_1("Deletes the selected profile")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.deleteProfileJButton.addActionListener_1(GenericModuleConfigurationJPanel.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setPreferredSize_1(Dimension.new().jinit_Dimension_2(1000, 100))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.screenCaptureJRadioButton.setText_1("Screen Captures")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.screenCaptureJRadioButton.setToolTipText_1("Records the screen into memory for logical processing")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.screenCaptureJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.screenCaptureJRadioButton.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.screenCaptureJRadioButton.addActionListener_1(GenericModuleConfigurationJPanel.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Profile Options")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Process From:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.savedCaptureJRadioButton.setText_1("Saved Images")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.savedCaptureJRadioButton.setToolTipText_1("Loads images from files for logical processing.  Usually for debugging your profile actions")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.savedCaptureJRadioButton.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.savedCaptureJRadioButton.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.savedCaptureJRadioButton.addActionListener_1(GenericModuleConfigurationJPanel.JAnon6.jnew(self).jinit_ActionListener_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureMotionAnalysisJCheckBox.setText_1("Motion Analysis")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureMotionAnalysisJCheckBox.setToolTipText_1("Uses image comparison and contraints to locate moving objects")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureMotionAnalysisJCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureMotionAnalysisJCheckBox.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureMotionAnalysisJCheckBox.addActionListener_1(GenericModuleConfigurationJPanel.JAnon7.jnew(self).jinit_ActionListener_0().jfields_JAnon7())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureComparisonJCheckBox.setText_1("Comparison")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureComparisonJCheckBox.setToolTipText_1("Compares the last two input images for multi image logic")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureComparisonJCheckBox.setBorder_1(BorderFactory.createEmptyBorder_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureComparisonJCheckBox.setMargin_1(Insets.new().jinit_Insets_4(0, 0, 0, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureComparisonJCheckBox.addActionListener_1(GenericModuleConfigurationJPanel.JAnon8.jnew(self).jinit_ActionListener_0().jfields_JAnon8())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3.setText_1("Image Processing:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3.setToolTipText_1("Turns on/off various extended image processing")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var jPanel1Layout = GroupLayout.new().jinit_GroupLayout_1(self.jPanel1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setLayout_1(jPanel1Layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setHorizontalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.screenCaptureJRadioButton).addComponent_1(self.jLabel1).addComponent_1(self.jLabel2).addComponent_1(self.savedCaptureJRadioButton).addComponent_1(self.captureMotionAnalysisJCheckBox).addComponent_1(self.captureComparisonJCheckBox).addComponent_1(self.jLabel3)).addContainerGap_2(22, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    jPanel1Layout.setVerticalGroup_1(jPanel1Layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(jPanel1Layout.createSequentialGroup_0().addComponent_1(self.jLabel1).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel2).addGap_3(7, 7, 7).addComponent_1(self.screenCaptureJRadioButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.savedCaptureJRadioButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.jLabel3).addGap_3(7, 7, 7).addComponent_1(self.captureComparisonJCheckBox).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.captureMotionAnalysisJCheckBox).addContainerGap_2(106, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var genericProfilesJPanelLayout = GroupLayout.new().jinit_GroupLayout_1(self.genericProfilesJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericProfilesJPanel.setLayout_1(genericProfilesJPanelLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    genericProfilesJPanelLayout.setHorizontalGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_1(self.newProfileJButton).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_1(self.deleteProfileJButton)).addGroup_1(genericProfilesJPanelLayout.createSequentialGroup_0().addComponent_4(self.genericProfilesJScrollPane, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addComponent_4(self.jPanel1, GroupLayout.DEFAULT_SIZE, 119, Short.MAX_VALUE))).addContainerGap_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    genericProfilesJPanelLayout.setVerticalGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(genericProfilesJPanelLayout.createSequentialGroup_0().addGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.newProfileJButton).addComponent_1(self.deleteProfileJButton)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(genericProfilesJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.jPanel1, GroupLayout.DEFAULT_SIZE, 246, Short.MAX_VALUE).addComponent_4(self.genericProfilesJScrollPane, GroupLayout.DEFAULT_SIZE, 246, Short.MAX_VALUE))))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericJTabbedPane.addTab_2("Profiles", self.genericProfilesJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var blankGenericProfileActionsJPanelLayout = GroupLayout.new().jinit_GroupLayout_1(self.blankGenericProfileActionsJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blankGenericProfileActionsJPanel.setLayout_1(blankGenericProfileActionsJPanelLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    blankGenericProfileActionsJPanelLayout.setHorizontalGroup_1(blankGenericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 395, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    blankGenericProfileActionsJPanelLayout.setVerticalGroup_1(blankGenericProfileActionsJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 275, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.genericJTabbedPane.addTab_2("Actions", self.blankGenericProfileActionsJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    add_1(self.genericJTabbedPane)
    if JThrowable.any_pending and JThrowable.pending != null: return

func savedCaptureJRadioButtonActionPerformed_1(evt):
    while true:
        if self.savedCaptureJRadioButton.isSelected_0():
            self.logUtil.putF_3("Selected", self, "savedCaptureJRadioButtonActionPerformed")
            if JThrowable.any_pending and JThrowable.pending != null: break
            getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.SAVED_CAPTURE)
            if JThrowable.any_pending and JThrowable.pending != null: break
            getSelectedGenericProfile_0().remove_1(GenericProfileDataWorkerType.SCREEN_CAPTURE)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.screenCaptureJRadioButton.setSelected_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            getGenericProfiles_0().save_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "savedCaptureJRadioButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func screenCaptureJRadioButtonActionPerformed_1(evt):
    while true:
        if self.screenCaptureJRadioButton.isSelected_0():
            self.logUtil.putF_3("Selected", self, "screenCaptureJRadioButtonActionPerformed")
            if JThrowable.any_pending and JThrowable.pending != null: break
            getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.SCREEN_CAPTURE)
            if JThrowable.any_pending and JThrowable.pending != null: break
            getSelectedGenericProfile_0().remove_1(GenericProfileDataWorkerType.SAVED_CAPTURE)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.savedCaptureJRadioButton.setSelected_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: break
            getGenericProfiles_0().save_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "screenCaptureJRadioButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func captureMotionAnalysisJCheckBoxActionPerformed_1(evt):
    while true:
        if self.captureMotionAnalysisJCheckBox.isSelected_0():
            getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.MOTION)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            getSelectedGenericProfile_0().remove_1(GenericProfileDataWorkerType.MOTION)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        getGenericProfiles_0().save_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "captureComparisonJCheckBoxActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func captureComparisonJCheckBoxActionPerformed_1(evt):
    while true:
        if self.captureComparisonJCheckBox.isSelected_0():
            getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.COMPARISON)
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            getSelectedGenericProfile_0().remove_1(GenericProfileDataWorkerType.COMPARISON)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        getGenericProfiles_0().save_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "captureComparisonJCheckBoxActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateProfileUI_1(profileNameString):
    getBlankGenericProfileActionsJPanel_0().removeAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (profileNameString != null):
        var genericProfileActionsJPanel = GenericProfileActionsJPanel.new().jinit_GenericProfileActionsJPanel_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        setSelectedGenericProfile_1(getGenericProfiles_0().get_1(profileNameString))
        if JThrowable.any_pending and JThrowable.pending != null: return
        getSelectedGenericProfile_0().setGenericProfileActions_1(GenericProfileActions.new().jinit_GenericProfileActions_2(genericProfileActionsJPanel, profileNameString))
        if JThrowable.any_pending and JThrowable.pending != null: return
        genericProfileActionsJPanel.setGenericProfileActions_1(getSelectedGenericProfile_0().getGenericProfileActions_0())
        if JThrowable.any_pending and JThrowable.pending != null: return
        genericProfileActionsJPanel.selectFirstElement_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var layout = getBlankGenericProfileActionsJPanel_0().getLayout_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 395, Short.MAX_VALUE).addComponent_4(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
        if JThrowable.any_pending and JThrowable.pending != null: return
        layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 256, Short.MAX_VALUE).addComponent_4(genericProfileActionsJPanel, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateProfileOptions_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.putF_3("Setting Configuration Profile JPanel", self, "updateProfileUI")
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.logUtil.putF_3("Null Configuration Profile", self, "updateProfileUI")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func selectFirstElement_0():
    self.genericProfilesJList.setModel_1(getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.genericProfilesJList.getModel_0().getSize_0() > 0):
        self.genericProfilesJList.setSelectedValue_2(self.genericProfilesJList.getModel_0().getElementAt_1(0), true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        updateProfileUI_1(self.genericProfilesJList.getModel_0().getElementAt_1(0))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateProfileOptions_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "updateProfileOptions")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var genericProfile = getSelectedGenericProfile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var vector = genericProfile.getGenericProfileDataWorkerTypeVector_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.screenCaptureJRadioButton.setSelected_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.savedCaptureJRadioButton.setSelected_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureComparisonJCheckBox.setSelected_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.captureMotionAnalysisJCheckBox.setSelected_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var size = vector.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var genericProfileDataWorkerType = vector.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            self.logUtil.putF_3((J.jstrs((J.jstrs(genericProfile.getName_0()) + J.jstrs(" has GenericProfileDataWorkerType: "))) + J.jstrs(J.d_toString_0(genericProfileDataWorkerType))), self, "updateProfileOptions")
            if JThrowable.any_pending and JThrowable.pending != null: return
            if J.jsame(genericProfileDataWorkerType, GenericProfileDataWorkerType.SCREEN_CAPTURE):
                self.logUtil.putF_3("Screen Capture Selected", self, "updateProfileOptions")
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.screenCaptureJRadioButton.setSelected_1(true)
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif J.jsame(genericProfileDataWorkerType, GenericProfileDataWorkerType.SAVED_CAPTURE):
                self.logUtil.putF_3("Saved Capture Selected", self, "updateProfileOptions")
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.savedCaptureJRadioButton.setSelected_1(true)
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif J.jsame(genericProfileDataWorkerType, GenericProfileDataWorkerType.COMPARISON):
                self.logUtil.putF_3("Checking Comparison Box", self, "updateProfileOptions")
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.captureComparisonJCheckBox.setSelected_1(true)
                if JThrowable.any_pending and JThrowable.pending != null: return
            elif J.jsame(genericProfileDataWorkerType, GenericProfileDataWorkerType.MOTION):
                self.logUtil.putF_3("Checking Motion Box", self, "updateProfileOptions")
                if JThrowable.any_pending and JThrowable.pending != null: return
                self.captureMotionAnalysisJCheckBox.setSelected_1(true)
                if JThrowable.any_pending and JThrowable.pending != null: return
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if ((not self.screenCaptureJRadioButton.isSelected_0()) and (not self.savedCaptureJRadioButton.isSelected_0())):
        self.screenCaptureJRadioButton.setSelected_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        getSelectedGenericProfile_0().add_1(GenericProfileDataWorkerType.SCREEN_CAPTURE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3(self.commonStrings.END, self, "updateProfileOptions")
    if JThrowable.any_pending and JThrowable.pending != null: return

func getBlankGenericProfileActionsJPanel_0():
    return self.blankGenericProfileActionsJPanel

func setBlankGenericProfileActionsJPanel_1(blankGenericProfileActionsJPanel):
    self.blankGenericProfileActionsJPanel = blankGenericProfileActionsJPanel

func getGenericProfiles_0():
    return self.genericProfiles

func setGenericProfiles_1(genericProfiles):
    self.genericProfiles = genericProfiles

func getSelectedGenericProfile_0():
    return self.selectedGenericProfile

func setSelectedGenericProfile_1(selectedGenericProfile):
    self.selectedGenericProfile = selectedGenericProfile

func genericProfilesJListValueChanged_1(evt):
    while true:
        var profileNameString = self.genericProfilesJList.getSelectedValue_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateProfileUI_1(profileNameString)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "genericProfilesJListValueChanged", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func deleteProfileJButtonActionPerformed_1(evt):
    while true:
        var anyType = self.genericProfilesJList.getSelectedValues_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(anyType)):
                var nextSelectedValueString = anyType[index]
                getGenericProfiles_0().remove_1(nextSelectedValueString)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        selectFirstElement_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "deleteProfileJButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func okNewProfileJButtonActionPerformed_1(evt):
    while true:
        var newProfileName = self.newProfileNameJTextField.getText_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        getGenericProfiles_0().add_1(newProfileName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.genericProfilesJList.setModel_1(getGenericProfiles_0().getDefaultListModelHelper_0().getListModel_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.genericProfilesJList.setSelectedValue_2(newProfileName, true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.newProfileJDialog.setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateProfileUI_1(newProfileName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "okNewProfileJButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func newProfileJButtonActionPerformed_1(evt):
    self.newProfileJDialog.setVisible_1(true)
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
        jouter.okNewProfileJButtonActionPerformed_1(evt)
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
        jouter.genericProfilesJListValueChanged_1(evt)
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
        jouter.newProfileJButtonActionPerformed_1(evt)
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
        jouter.deleteProfileJButtonActionPerformed_1(evt)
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
        jouter.screenCaptureJRadioButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon6 extends ActionListener:
    const jinterfaces_JAnon6 = " "
    const jclassname_JAnon6 = "JAnon6"
    var jouter = null
    static func jnew(o):
        var r = JAnon6.new()
        r.jouter = o
        return r
    func jfields_JAnon6():
        return self
    
    func actionPerformed_1(evt):
        jouter.savedCaptureJRadioButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon7 extends ActionListener:
    const jinterfaces_JAnon7 = " "
    const jclassname_JAnon7 = "JAnon7"
    var jouter = null
    static func jnew(o):
        var r = JAnon7.new()
        r.jouter = o
        return r
    func jfields_JAnon7():
        return self
    
    func actionPerformed_1(evt):
        jouter.captureMotionAnalysisJCheckBoxActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon8 extends ActionListener:
    const jinterfaces_JAnon8 = " "
    const jclassname_JAnon8 = "JAnon8"
    var jouter = null
    static func jnew(o):
        var r = JAnon8.new()
        r.jouter = o
        return r
    func jfields_JAnon8():
        return self
    
    func actionPerformed_1(evt):
        jouter.captureComparisonJCheckBoxActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

