# Generated Code Do Not Modify
# package org.allbinary.input.automation
class_name InputAutomationJFrame
extends JFrame

const jinterfaces_InputAutomationJFrame = " InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener "
const jclassname_InputAutomationJFrame = "org.allbinary.input.automation.InputAutomationJFrame"
var logUtil = null
var commonStrings = null
var inputAutomationModuleConfigurations = null
var inputAutomationModuleFactory = null
var inputAutomationModuleInterface = null
var runnableInterface = null
var thread = null
var helpSet = null
var uri = null
var aboutJMenuItem = null
var automationModuleConfigurationJPanel = null
var gameRobotJTabbedPane = null
var helpJMenuItem = null
var inputAutomationModuleJList = null
var inputAutomationModuleJPanel = null
var jScrollPane1 = null
var mainJMenuBar = null
var modulesJMenuItem = null
var noModuleSelectedJDialog = null
var noModuleSelectedJLabel = null
var optionsJMenu = null
var processingJMenu = null
var startJMenuItem = null
var stopJMenuItem = null
var stopOnFocusJCheckBoxMenuItem = null
var subscriptionJMenuItem = null
var toolsJMenu = null
var updatesJMenuItem = null
static var INPUTAUTOMATION_JFRAME = null
static func jget_INPUTAUTOMATION_JFRAME():
    return INPUTAUTOMATION_JFRAME
static func jset_INPUTAUTOMATION_JFRAME(value):
    INPUTAUTOMATION_JFRAME = value
    return value

func jfields_InputAutomationJFrame():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.inputAutomationModuleConfigurations = InputAutomationModuleConfigurations.new().jinit_InputAutomationModuleConfigurations_0()
    self.uri = URI.new().jinit_URI_1("http://geocities.com/allbinary/")
    return self

func jinit_InputAutomationJFrame_0():
    super.jinit_JFrame_0()
    self.jfields_InputAutomationJFrame()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var url = getClass_0().getResource_1("/help/Help.hs")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.logUtil.putF_3((J.jstrs("URL: ") + J.jstr(url)), self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.helpSet = JavaHelpUtil.getInstance_0().getHelpSet_1(url)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    url = getClass_0().getResource_1("/resources/allbinaryicon8bit.jpg")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var imageIcon = ImageIcon.new().jinit_ImageIcon_1(url)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setIconImage_1(imageIcon.getImage_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func helpSetAdded_1(helpSetEvent):
    self.helpSet.add_1(helpSetEvent.getHelpSet_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func helpSetRemoved_1(helpSetEvent):
    self.helpSet.remove_1(helpSetEvent.getHelpSet_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_0():
    var inputAutomationConfigurationFactory = InputAutomationConfigurationFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    inputAutomationConfigurationFactory.init_1(InputAutomationClientInformationFactory.getInstance_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var inputAutomationModuleConfigurationList = inputAutomationConfigurationFactory.inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (inputAutomationModuleConfigurationList == null):
        pass
    else:
        self.inputAutomationModuleConfigurations = InputAutomationModuleConfigurations.new().jinit_InputAutomationModuleConfigurations_1(inputAutomationModuleConfigurationList)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationModuleFactory = InputAutomationModuleFactoryFactory.new().jinit_InputAutomationModuleFactoryFactory_2(self.inputAutomationModuleConfigurations, self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    (JListSwingWorker.new().jinit_JListSwingWorker_2(self.inputAutomationModuleJList, self.inputAutomationModuleFactory.getListModel_0())).execute_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameRobotJTabbedPane.setEnabledAt_2(1, false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameRobotJTabbedPane.setSelectedIndex_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func initComponents_0():
    self.noModuleSelectedJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.noModuleSelectedJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameRobotJTabbedPane = JTabbedPane.new().jinit_JTabbedPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationModuleJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jScrollPane1 = JScrollPane.new().jinit_JScrollPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationModuleJList = JList.new().jinit_JList_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.automationModuleConfigurationJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJMenuBar = JMenuBar.new().jinit_JMenuBar_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.startJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionsJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopOnFocusJCheckBoxMenuItem = JCheckBoxMenuItem.new().jinit_JCheckBoxMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toolsJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.helpJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.updatesJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.subscriptionJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modulesJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aboutJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.noModuleSelectedJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(200, 100))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.noModuleSelectedJLabel.setText_1("Please Select A Module")
    if JThrowable.any_pending and JThrowable.pending != null: return
    var noModuleSelectedJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.noModuleSelectedJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.noModuleSelectedJDialog.getContentPane_0().setLayout_1(noModuleSelectedJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    noModuleSelectedJDialogLayout.setHorizontalGroup_1(noModuleSelectedJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(noModuleSelectedJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(self.noModuleSelectedJLabel).addContainerGap_2(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    noModuleSelectedJDialogLayout.setVerticalGroup_1(noModuleSelectedJDialogLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_5(self.noModuleSelectedJLabel, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 48, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setDefaultCloseOperation_1(WindowConstants.EXIT_ON_CLOSE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setMinimumSize_1(Dimension.new().jinit_Dimension_2(325, 215))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setResizable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    addWindowFocusListener_1(InputAutomationJFrame.JAnon1.jnew(self).jinit_WindowFocusListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    addFocusListener_1(InputAutomationJFrame.JAnon2.jnew(self).jinit_FocusAdapter_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameRobotJTabbedPane.setMinimumSize_1(Dimension.new().jinit_Dimension_2(320, 200))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationModuleJList.setMinimumSize_1(Dimension.new().jinit_Dimension_2(200, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationModuleJList.addListSelectionListener_1(InputAutomationJFrame.JAnon3.jnew(self).jinit_ListSelectionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jScrollPane1.setViewportView_1(self.inputAutomationModuleJList)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var inputAutomationModuleJPanelLayout = GroupLayout.new().jinit_GroupLayout_1(self.inputAutomationModuleJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.inputAutomationModuleJPanel.setLayout_1(inputAutomationModuleJPanelLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    inputAutomationModuleJPanelLayout.setHorizontalGroup_1(inputAutomationModuleJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4(self.jScrollPane1, GroupLayout.PREFERRED_SIZE, 199, GroupLayout.PREFERRED_SIZE).addContainerGap_2(367, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    inputAutomationModuleJPanelLayout.setVerticalGroup_1(inputAutomationModuleJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4(self.jScrollPane1, GroupLayout.PREFERRED_SIZE, 330, GroupLayout.PREFERRED_SIZE).addContainerGap_2(GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameRobotJTabbedPane.addTab_2("Modules", self.inputAutomationModuleJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var automationModuleConfigurationJPanelLayout = GroupLayout.new().jinit_GroupLayout_1(self.automationModuleConfigurationJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.automationModuleConfigurationJPanel.setLayout_1(automationModuleConfigurationJPanelLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    automationModuleConfigurationJPanelLayout.setHorizontalGroup_1(automationModuleConfigurationJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 566, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    automationModuleConfigurationJPanelLayout.setVerticalGroup_1(automationModuleConfigurationJPanelLayout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 334, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.gameRobotJTabbedPane.addTab_2("Configuration", self.automationModuleConfigurationJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.setText_1("Processing")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.setToolTipText_1("Set module processing state")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.startJMenuItem.setText_1(self.commonStrings.START)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.startJMenuItem.addActionListener_1(InputAutomationJFrame.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.startJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopJMenuItem.setText_1("Stop")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopJMenuItem.addActionListener_1(InputAutomationJFrame.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.stopJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJMenuBar.add_1(self.processingJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionsJMenu.setText_1("Options")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionsJMenu.addActionListener_1(InputAutomationJFrame.JAnon6.jnew(self).jinit_ActionListener_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopOnFocusJCheckBoxMenuItem.setSelected_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopOnFocusJCheckBoxMenuItem.setEnabled_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopOnFocusJCheckBoxMenuItem.setLabel_1("Stop Module On Focus")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopOnFocusJCheckBoxMenuItem.addActionListener_1(InputAutomationJFrame.JAnon7.jnew(self).jinit_ActionListener_0().jfields_JAnon7())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.optionsJMenu.add_1(self.stopOnFocusJCheckBoxMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJMenuBar.add_1(self.optionsJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toolsJMenu.setText_1("Help")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.helpJMenuItem.setText_1("Help")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.helpJMenuItem.addActionListener_1(InputAutomationJFrame.JAnon8.jnew(self).jinit_ActionListener_0().jfields_JAnon8())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toolsJMenu.add_1(self.helpJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.updatesJMenuItem.setText_1("Updates")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.updatesJMenuItem.addActionListener_1(InputAutomationJFrame.JAnon9.jnew(self).jinit_ActionListener_0().jfields_JAnon9())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toolsJMenu.add_1(self.updatesJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.subscriptionJMenuItem.setText_1("Subscription")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.subscriptionJMenuItem.addActionListener_1(InputAutomationJFrame.JAnon10.jnew(self).jinit_ActionListener_0().jfields_JAnon10())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toolsJMenu.add_1(self.subscriptionJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modulesJMenuItem.setText_1("Module Manager")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.modulesJMenuItem.addActionListener_1(InputAutomationJFrame.JAnon11.jnew(self).jinit_ActionListener_0().jfields_JAnon11())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toolsJMenu.add_1(self.modulesJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aboutJMenuItem.setText_1("About")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.aboutJMenuItem.addActionListener_1(InputAutomationJFrame.JAnon12.jnew(self).jinit_ActionListener_0().jfields_JAnon12())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.toolsJMenu.add_1(self.aboutJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJMenuBar.add_1(self.toolsJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setJMenuBar_1(self.mainJMenuBar)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    getContentPane_0().setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_5(self.gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 571, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_5(self.gameRobotJTabbedPane, GroupLayout.Alignment.TRAILING, GroupLayout.DEFAULT_SIZE, 359, Short.MAX_VALUE))
    if JThrowable.any_pending and JThrowable.pending != null: return
    pack_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func subscriptionJMenuItemActionPerformed_1(evt):
    while true:
        Desktop.getDesktop_0().browse_1(self.uri)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "subscriptionJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func updatesJMenuItemActionPerformed_1(evt):
    while true:
        Desktop.getDesktop_0().browse_1(self.uri)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "updatesJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func aboutJMenuItemActionPerformed_1(evt):
    var textJDialog = BasicTextJDialog.new().jinit_BasicTextJDialog_1("Copyright (c) 2002-2007 AllBinary")
    if JThrowable.any_pending and JThrowable.pending != null: return
    textJDialog.setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return
    textJDialog.setLocationRelativeTo_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func modulesJMenuItemActionPerformed_1(evt):
    while true:
        DesktopBundle.new().jinit_DesktopBundle_0().start_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "modulesJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func helpJMenuItemActionPerformed_1(evt):
    JavaHelpUtil.getInstance_0().show_1(self.helpSet)
    if JThrowable.any_pending and JThrowable.pending != null: return

func stopOnFocusJCheckBoxMenuItemActionPerformed_1(evt):
    pass

func optionsJMenuActionPerformed_1(evt):
    pass

func formWindowLostFocus_1(evt):
    self.logUtil.putF_3("Nothing", self, "focusLost")
    if JThrowable.any_pending and JThrowable.pending != null: return

func formWindowGainedFocus_1(evt):
    if self.stopOnFocusJCheckBoxMenuItem.isSelected_0():
        self.logUtil.putF_3("Stopping", self, "focusGained")
        if JThrowable.any_pending and JThrowable.pending != null: return
        if (self.runnableInterface != null):
            self.runnableInterface.setRunning_1(false)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func formFocusLost_1(evt):
    pass

func formFocusGained_1(evt):
    pass

func inputAutomationModuleJListValueChanged_1(evt):
    while true:
        var gameAutomationRobotModuleNameString = self.inputAutomationModuleJList.getSelectedValue_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (gameAutomationRobotModuleNameString != null):
            self.inputAutomationModuleInterface = self.inputAutomationModuleFactory.getInstance_1(gameAutomationRobotModuleNameString)
            if JThrowable.any_pending and JThrowable.pending != null: break
            getAutomationModuleConfigurationJPanel_0().removeAll_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var layout = getAutomationModuleConfigurationJPanel_0().getLayout_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 395, Short.MAX_VALUE).addComponent_4(self.inputAutomationModuleInterface.getConfigurationJPanel_0(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
            if JThrowable.any_pending and JThrowable.pending != null: break
            layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGap_3(0, 256, Short.MAX_VALUE).addComponent_4(self.inputAutomationModuleInterface.getConfigurationJPanel_0(), GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gameRobotJTabbedPane.setEnabledAt_2(1, true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3((J.jstrs((J.jstrs("Setting Module: ") + J.jstrs(gameAutomationRobotModuleNameString))) + J.jstrs(" and Configuration JPanel")), self, "gameAutomationRobotModuleJListValueChanged")
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.logUtil.putF_3("Module name was null", self, "gameAutomationRobotModuleJListValueChanged")
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.gameRobotJTabbedPane.setEnabledAt_2(1, false)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "gameAutomationRobotModuleJListValueChanged", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func stopJMenuItemActionPerformed_1(evt):
    if (self.runnableInterface != null):
        self.runnableInterface.setRunning_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        self.noModuleSelectedJDialog.setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.noModuleSelectedJDialog.setLocationRelativeTo_1(self)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func startJMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3("Starting", self, "startJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (self.inputAutomationModuleInterface != null):
            self.runnableInterface = self.inputAutomationModuleInterface.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (self.runnableInterface != null):
                self.thread = JThread.new().jinit_JThread_1(self.runnableInterface)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.thread.setPriority_1((JThread.MIN_PRIORITY + 1))
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.thread.start_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            else:
                self.logUtil.putF_3("Runnnable was null", self, "startJMenuItemActionPerformed")
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.noModuleSelectedJDialog.setVisible_1(true)
                if JThrowable.any_pending and JThrowable.pending != null: break
                self.noModuleSelectedJDialog.setLocationRelativeTo_1(self)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            self.logUtil.putF_3("InputAutomationModuleInterface was null", self, "startJMenuItemActionPerformed")
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.noModuleSelectedJDialog.setVisible_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.noModuleSelectedJDialog.setLocationRelativeTo_1(self)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "startJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

static func getInstance_0():
    return InputAutomationJFrame.INPUTAUTOMATION_JFRAME

static func destroy_0():
    InputAutomationJFrame.INPUTAUTOMATION_JFRAME.setVisible_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return

static func create_1(inputAutomationBundleActivatorListenerInterface):
    LogConfigTypeFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var appUrlGlobals = AppUrlGlobals.new().jinit_AppUrlGlobals_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    appUrlGlobals.setWebappPath_1("G:/mnt/bc/mydev/work_automation/automation/run/")
    if JThrowable.any_pending and JThrowable.pending != null: return
    URLGLOBALS.init_1(appUrlGlobals)
    if JThrowable.any_pending and JThrowable.pending != null: return
    WebappClassLoaderInfo.setLoader_1(J.d_getClass_0(appUrlGlobals).getClassLoader_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    EventQueue.invokeLater_1(InputAutomationJFrame.JAnon13.jnew(null, inputAutomationBundleActivatorListenerInterface).jinit_ARunnable_0().jfields_JAnon13())
    if JThrowable.any_pending and JThrowable.pending != null: return

static func main_1(args):
    InputAutomationJFrame.create_1(null)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAutomationModuleConfigurationJPanel_0():
    return self.automationModuleConfigurationJPanel

func setAutomationModuleConfigurationJPanel_1(automationModuleConfigurationJPanel):
    self.automationModuleConfigurationJPanel = automationModuleConfigurationJPanel

func onAdd_1_InputAutomationRobotChangeEvent(inputAutomationRobotChangeEvent):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "onAdd")
        if JThrowable.any_pending and JThrowable.pending != null: break
        InputRobotFactory.getInstance_0().add_1(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onAdd", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onRemove_1_InputAutomationRobotChangeEvent(inputAutomationRobotChangeEvent):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "onRemove")
        if JThrowable.any_pending and JThrowable.pending != null: break
        InputRobotFactory.getInstance_0().add_1(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onRemove", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onAdd_1_InputAutomationConfigurationModuleChangeEvent(inputAutomationConfigurationChangeEvent):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "onAdd")
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.inputAutomationModuleConfigurations.add_1(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        init_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onAdd", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onRemove_1_InputAutomationConfigurationModuleChangeEvent(inputAutomationConfigurationChangeEvent):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "onRemove")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputAutomationConfiguration = InputAutomationConfigurationFactory.getInstance_0().inputAutomationConfiguration
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputAutomationModuleConfigurationList = inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (inputAutomationModuleConfigurationList == null):
            var logUtil = LogUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            var commonStrings = CommonStrings.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            logUtil.putF_3((J.jstrs("inputAutomationModuleConfigurationList: ") + J.jstr(inputAutomationModuleConfigurationList)), self, commonStrings.INIT)
            if JThrowable.any_pending and JThrowable.pending != null: break
            JThrowable.jraise(Exception.new().jinit_Exception_0())
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var inputAutomationModuleConfigurations = InputAutomationModuleConfigurations.new().jinit_InputAutomationModuleConfigurations_1(inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        inputAutomationModuleConfigurations.remove_1(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        init_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onRemove", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends WindowFocusListener:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func windowGainedFocus_1(evt):
        jouter.formWindowGainedFocus_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func windowLostFocus_1(evt):
        jouter.formWindowLostFocus_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon2 extends FocusAdapter:
    const jinterfaces_JAnon2 = " "
    const jclassname_JAnon2 = "JAnon2"
    var jouter = null
    static func jnew(o):
        var r = JAnon2.new()
        r.jouter = o
        return r
    func jfields_JAnon2():
        return self
    
    func focusGained_1(evt):
        jouter.formFocusGained_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func focusLost_1(evt):
        jouter.formFocusLost_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon3 extends ListSelectionListener:
    const jinterfaces_JAnon3 = " "
    const jclassname_JAnon3 = "JAnon3"
    var jouter = null
    static func jnew(o):
        var r = JAnon3.new()
        r.jouter = o
        return r
    func jfields_JAnon3():
        return self
    
    func valueChanged_1(evt):
        jouter.inputAutomationModuleJListValueChanged_1(evt)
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
        jouter.startJMenuItemActionPerformed_1(evt)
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
        jouter.stopJMenuItemActionPerformed_1(evt)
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
        jouter.optionsJMenuActionPerformed_1(evt)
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
        jouter.stopOnFocusJCheckBoxMenuItemActionPerformed_1(evt)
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
        jouter.helpJMenuItemActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon9 extends ActionListener:
    const jinterfaces_JAnon9 = " "
    const jclassname_JAnon9 = "JAnon9"
    var jouter = null
    static func jnew(o):
        var r = JAnon9.new()
        r.jouter = o
        return r
    func jfields_JAnon9():
        return self
    
    func actionPerformed_1(evt):
        jouter.updatesJMenuItemActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon10 extends ActionListener:
    const jinterfaces_JAnon10 = " "
    const jclassname_JAnon10 = "JAnon10"
    var jouter = null
    static func jnew(o):
        var r = JAnon10.new()
        r.jouter = o
        return r
    func jfields_JAnon10():
        return self
    
    func actionPerformed_1(evt):
        jouter.subscriptionJMenuItemActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon11 extends ActionListener:
    const jinterfaces_JAnon11 = " "
    const jclassname_JAnon11 = "JAnon11"
    var jouter = null
    static func jnew(o):
        var r = JAnon11.new()
        r.jouter = o
        return r
    func jfields_JAnon11():
        return self
    
    func actionPerformed_1(evt):
        jouter.modulesJMenuItemActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon12 extends ActionListener:
    const jinterfaces_JAnon12 = " "
    const jclassname_JAnon12 = "JAnon12"
    var jouter = null
    static func jnew(o):
        var r = JAnon12.new()
        r.jouter = o
        return r
    func jfields_JAnon12():
        return self
    
    func actionPerformed_1(evt):
        jouter.aboutJMenuItemActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon13 extends ARunnable:
    const jinterfaces_JAnon13 = " "
    const jclassname_JAnon13 = "JAnon13"
    var jouter = null
    var inputAutomationBundleActivatorListenerInterface = null
    static func jnew(o, inputAutomationBundleActivatorListenerInterface):
        var r = JAnon13.new()
        r.jouter = o
        r.inputAutomationBundleActivatorListenerInterface = inputAutomationBundleActivatorListenerInterface
        return r
    func jfields_JAnon13():
        return self
    
    func run_0():
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        while true:
            logUtil.putF_3("Running", self, commonStrings.RUN)
            if JThrowable.any_pending and JThrowable.pending != null: break
            InputAutomationJFrame.jset_INPUTAUTOMATION_JFRAME(InputAutomationJFrame.new().jinit_InputAutomationJFrame_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            InputRobotFactory.getInstance_0().addListener_1(InputAutomationJFrame.getInstance_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (inputAutomationBundleActivatorListenerInterface != null):
                inputAutomationBundleActivatorListenerInterface.registerAsService_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
                inputAutomationBundleActivatorListenerInterface.useServices_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            InputAutomationJFrame.jget_INPUTAUTOMATION_JFRAME().setVisible_1(true)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.RUN, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

