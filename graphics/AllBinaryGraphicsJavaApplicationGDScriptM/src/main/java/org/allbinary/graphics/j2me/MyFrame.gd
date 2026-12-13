# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me
class_name MyFrame
extends JFrame

const jinterfaces_MyFrame = " FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener "
const jclassname_MyFrame = "org.allbinary.graphics.j2me.MyFrame"
var logUtil = null
var commonStrings = null
var guiLog = null
var xslHelper = null
var JAVA_TEMPLATE = "svgExport.xsl"
var SAVEEXTENSION = ".gxml"
var JAVAEXTENSION = ".javax"
var fileJDialog = null
var rotateJDialog = null
var animateJButton = null
var autoDamageJMenuItem = null
var autoExplodeJMenuItem = null
var autoGrowJMenuItem = null
var autoRotateGenerationJMenuItem = null
var autoSheildMenuItem = null
var autoShrinkJMenuItem = null
var centerJMenuItem = null
var copyJMenuItem1 = null
var exitJMenuItem = null
var explodeAllJMenuItem = null
var exportJMenuItem1 = null
var fileJMenu = null
var frameJMenu = null
var generateJMenu = null
var insertAfterJMenuItem = null
var insertBeforeJMenuItem = null
var jButton1 = null
var jButton2 = null
var jButton3 = null
var jButton4 = null
var jButton41 = null
var jButton5 = null
var jMenu1 = null
var jMenuItem1 = null
var jPanel1 = null
var jTabbedPane = null
var jToolBar1 = null
var mainJPanel = null
var menuJMenuBar = null
var newJMenuItem = null
var nextFrameJMenuItem = null
var objectJMenu = null
var openJButton = null
var openJMenuItem = null
var playJButton = null
var previousFrameJMenuItem = null
var removeJMenuItem = null
var saveAsJMenuItem = null
var saveJButton = null
var saveJMenuItem = null
var statusJPanel = null
var stopJjButton = null
var viewJMenu = null
var zoomInJMenuItem = null
var zoomOutJMenuItem = null
static var MAXWORKAREAS = 10
static func jget_MAXWORKAREAS():
    jclinit_MyFrame()
    return MAXWORKAREAS
static func jset_MAXWORKAREAS(value):
    jclinit_MyFrame()
    MAXWORKAREAS = value
    return value
static var numberOfWorkAreas = 0
static func jget_numberOfWorkAreas():
    jclinit_MyFrame()
    return numberOfWorkAreas
static func jset_numberOfWorkAreas(value):
    jclinit_MyFrame()
    numberOfWorkAreas = value
    return value
static var PATH = "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication"
static func jget_PATH():
    jclinit_MyFrame()
    return PATH
static func jset_PATH(value):
    jclinit_MyFrame()
    PATH = value
    return value
static var SAVE_PATH = null
static func jget_SAVE_PATH():
    jclinit_MyFrame()
    return SAVE_PATH
static func jset_SAVE_PATH(value):
    jclinit_MyFrame()
    SAVE_PATH = value
    return value
static var TEMPLATE_EXPORT_PATH = null
static func jget_TEMPLATE_EXPORT_PATH():
    jclinit_MyFrame()
    return TEMPLATE_EXPORT_PATH
static func jset_TEMPLATE_EXPORT_PATH(value):
    jclinit_MyFrame()
    TEMPLATE_EXPORT_PATH = value
    return value
static var statusJLabel = null
static func jget_statusJLabel():
    jclinit_MyFrame()
    return statusJLabel
static func jset_statusJLabel(value):
    jclinit_MyFrame()
    statusJLabel = value
    return value

static var jclinitstate_MyFrame = false
static func jclinit_MyFrame():
    if jclinitstate_MyFrame:
        return
    jclinitstate_MyFrame = true
    SAVE_PATH = (J.jstr(MyFrame.PATH) + J.jstrs("/save"))
    TEMPLATE_EXPORT_PATH = (J.jstr(MyFrame.PATH) + J.jstrs("/templates/export"))

func jfields_MyFrame():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.guiLog = GuiLog.getInstance_0()
    self.xslHelper = XslHelper.getInstance_0()
    return self

func jinit_MyFrame_0():
    jclinit_MyFrame()
    super.jinit_JFrame_0()
    self.jfields_MyFrame()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSize_1(Dimension.new().jinit_Dimension_2(550, 400))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.mainJPanel.setSize_1(Dimension.new().jinit_Dimension_2(550, 400))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.jTabbedPane.setSize_1(Dimension.new().jinit_Dimension_2(550, 400))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.fileJDialog = FileJDialog.new().jinit_FileJDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.fileJDialog.addFinishedListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.rotateJDialog = RotateJDialog.new().jinit_RotateJDialog_2(self, false)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.jToolBar1 = JToolBar.new().jinit_JToolBar_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton2 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton3 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton4 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton41 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton5 = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.animateJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.playJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopJjButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jTabbedPane = JTabbedPane.new().jinit_JTabbedPane_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.statusJPanel = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    MyFrame.statusJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.menuJMenuBar = JMenuBar.new().jinit_JMenuBar_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveAsJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.exportJMenuItem1 = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.exitJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.viewJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.zoomInJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.zoomOutJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.objectJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.explodeAllJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.previousFrameJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.nextFrameJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.removeJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyJMenuItem1 = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.insertAfterJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.insertBeforeJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.centerJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoDamageJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoExplodeJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoGrowJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jMenuItem1 = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoRotateGenerationJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoSheildMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoShrinkJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jMenu1 = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    addWindowListener_1(MyFrame.JAnon1.jnew(self).jinit_WindowAdapter_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton2.setText_1("New")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton2.addActionListener_1(MyFrame.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.jButton2)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJButton.setText_1("Save")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJButton.addActionListener_1(MyFrame.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.saveJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1.setText_1("Export")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton1.addActionListener_1(MyFrame.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.jButton1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openJButton.setText_1("Open")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openJButton.addActionListener_1(MyFrame.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.openJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton3.setText_1("Copy")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.jButton3)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton4.setText_1("Insert Before")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.jButton4)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton41.setText_1("Insert After")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.jButton41)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jButton5.setText_1("Delete")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.jButton5)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.animateJButton.setText_1("AnimateEdit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.animateJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.playJButton.setText_1("Play")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.playJButton.addMouseListener_1(MyFrame.JAnon6.jnew(self).jinit_MouseAdapter_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.playJButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopJjButton.setText_1("Stop")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.stopJjButton.addMouseListener_1(MyFrame.JAnon7.jnew(self).jinit_MouseAdapter_0().jfields_JAnon7())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jToolBar1.add_1(self.stopJjButton)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getContentPane_0().add_2(self.jToolBar1, BorderLayout.NORTH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jTabbedPane.setMinimumSize_1(Dimension.new().jinit_Dimension_2(550, 400))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jTabbedPane.addChangeListener_1(MyFrame.JAnon8.jnew(self).jinit_ChangeListener_0().jfields_JAnon8())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJPanel.add_1(self.jTabbedPane)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.add_1(self.mainJPanel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getContentPane_0().add_2(self.jPanel1, BorderLayout.CENTER)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.statusJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    MyFrame.statusJLabel.setText_1("Status Bar")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.statusJPanel.add_1(MyFrame.statusJLabel)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getContentPane_0().add_2(self.statusJPanel, BorderLayout.SOUTH)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.setText_1("File")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.addActionListener_1(MyFrame.JAnon9.jnew(self).jinit_ActionListener_0().jfields_JAnon9())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newJMenuItem.setText_1("New")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.newJMenuItem.addActionListener_1(MyFrame.JAnon10.jnew(self).jinit_ActionListener_0().jfields_JAnon10())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.add_1(self.newJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openJMenuItem.setText_1("Open")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openJMenuItem.addActionListener_1(MyFrame.JAnon11.jnew(self).jinit_ActionListener_0().jfields_JAnon11())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.add_1(self.openJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJMenuItem.setText_1("Save")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveJMenuItem.addMouseListener_1(MyFrame.JAnon12.jnew(self).jinit_MouseAdapter_0().jfields_JAnon12())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.add_1(self.saveJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.saveAsJMenuItem.setText_1("SaveAs")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.add_1(self.saveAsJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.exportJMenuItem1.setText_1("Export")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.exportJMenuItem1.addActionListener_1(MyFrame.JAnon13.jnew(self).jinit_ActionListener_0().jfields_JAnon13())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.add_1(self.exportJMenuItem1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.exitJMenuItem.setText_1("Exit")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.exitJMenuItem.addActionListener_1(MyFrame.JAnon14.jnew(self).jinit_ActionListener_0().jfields_JAnon14())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.add_1(self.exitJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.menuJMenuBar.add_1(self.fileJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.viewJMenu.setText_1("View")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.zoomInJMenuItem.setText_1("Zoom In")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.zoomInJMenuItem.addMouseListener_1(MyFrame.JAnon15.jnew(self).jinit_MouseAdapter_0().jfields_JAnon15())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.viewJMenu.add_1(self.zoomInJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.zoomOutJMenuItem.setText_1("Zoom Out")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.zoomOutJMenuItem.addMouseListener_1(MyFrame.JAnon16.jnew(self).jinit_MouseAdapter_0().jfields_JAnon16())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.viewJMenu.add_1(self.zoomOutJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.menuJMenuBar.add_1(self.viewJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.objectJMenu.setText_1("Objects")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.explodeAllJMenuItem.setText_1("Explode All")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.explodeAllJMenuItem.addMouseListener_1(MyFrame.JAnon17.jnew(self).jinit_MouseAdapter_0().jfields_JAnon17())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.objectJMenu.add_1(self.explodeAllJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.menuJMenuBar.add_1(self.objectJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameJMenu.setText_1("Frame")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameJMenu.addActionListener_1(MyFrame.JAnon18.jnew(self).jinit_ActionListener_0().jfields_JAnon18())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.previousFrameJMenuItem.setText_1("Previous")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameJMenu.add_1(self.previousFrameJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.nextFrameJMenuItem.setText_1(CommonLabels.getInstance_0().NEXT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameJMenu.add_1(self.nextFrameJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.removeJMenuItem.setText_1("Remove")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameJMenu.add_1(self.removeJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.copyJMenuItem1.setText_1("Copy")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameJMenu.add_1(self.copyJMenuItem1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.insertAfterJMenuItem.setText_1("Ins After")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameJMenu.add_1(self.insertAfterJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.insertBeforeJMenuItem.setText_1("Ins Before")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.frameJMenu.add_1(self.insertBeforeJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.menuJMenuBar.add_1(self.frameJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu.setText_1("Generate")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.centerJMenuItem.setText_1("Center")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.centerJMenuItem.addActionListener_1(MyFrame.JAnon19.jnew(self).jinit_ActionListener_0().jfields_JAnon19())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu.add_1(self.centerJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoDamageJMenuItem.setText_1("Damage")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu.add_1(self.autoDamageJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoExplodeJMenuItem.setText_1("Explode")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoExplodeJMenuItem.addMouseListener_1(MyFrame.JAnon20.jnew(self).jinit_MouseAdapter_0().jfields_JAnon20())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu.add_1(self.autoExplodeJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoGrowJMenuItem.setText_1("Grow")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu.add_1(self.autoGrowJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jMenuItem1.setText_1("Mirror")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jMenuItem1.addActionListener_1(MyFrame.JAnon21.jnew(self).jinit_ActionListener_0().jfields_JAnon21())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu.add_1(self.jMenuItem1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoRotateGenerationJMenuItem.setText_1("Rotate")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoRotateGenerationJMenuItem.addMouseListener_1(MyFrame.JAnon22.jnew(self).jinit_MouseAdapter_0().jfields_JAnon22())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu.add_1(self.autoRotateGenerationJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoSheildMenuItem.setText_1("Shield")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu.add_1(self.autoSheildMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.autoShrinkJMenuItem.setText_1("Shrink")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateJMenu.add_1(self.autoShrinkJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.menuJMenuBar.add_1(self.generateJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jMenu1.setText_1("Help")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.menuJMenuBar.add_1(self.jMenu1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setJMenuBar_1(self.menuJMenuBar)
    if JThrowable.any_pending and JThrowable.pending != null: return
    pack_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func explodeAllJMenuItemMousePressed_1(evt):
    while true:
        MyCanvasEventService.fire_1(MyCanvasEvent.new().jinit_MyCanvasEvent_1(MyCanvasEventSource.new().jinit_MyCanvasEventSource_2(MyCanvasEventService.EXPLODE, null)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "explodeAllJMenuItemMousePressed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func autoExplodeJMenuItemMousePressed_1(evt):
    while true:
        MyCanvasEventService.fire_1(MyCanvasEvent.new().jinit_MyCanvasEvent_1(MyCanvasEventSource.new().jinit_MyCanvasEventSource_2(MyCanvasEventService.AUTOEXPLODE, null)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "autoExplodeJMenuItemMousePressed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func stopJjButtonMousePressed_1(evt):
    getSelectedWorkArea_0().stop_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func playJButtonMousePressed_1(evt):
    getSelectedWorkArea_0().play_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func autoRotateGenerationJMenuItemMousePressed_1(evt):
    self.rotateJDialog.setVisible_1(true)
    if JThrowable.any_pending and JThrowable.pending != null: return

func zoomOutJMenuItemMousePressed_1(evt):
    getSelectedWorkArea_0().changeZoom_1((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func zoomInJMenuItemMousePressed_1(evt):
    getSelectedWorkArea_0().changeZoom_1(1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func openJMenuItemActionPerformed_1(evt):
    openGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func exportJMenuItem1ActionPerformed_1(evt):
    export__0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func saveJMenuItemMousePressed_1(evt):
    save_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func jTabbedPaneStateChanged_1(evt):
    updateSelectedWorkArea_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func frameJMenuActionPerformed_1(evt):
    pass

func exitJMenuItemActionPerformed_1(evt):
    System.exit_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func newJMenuItemActionPerformed_1(evt):
    newGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func fileJMenuActionPerformed_1(evt):
    pass

func exitForm_1(evt):
    System.exit_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func openJButtonActionPerformed_1(evt):
    openGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func jButton2ActionPerformed_1(evt):
    newGraphics_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func centerJMenuItemActionPerformed_1(evt):
    while true:
        MyCanvasEventService.fire_1(MyCanvasEvent.new().jinit_MyCanvasEvent_1(MyCanvasEventSource.new().jinit_MyCanvasEventSource_2(MyCanvasEventService.CENTER, null)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "centerJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func saveJButtonActionPerformed_1(evt):
    save_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func jButton1ActionPerformed_1(evt):
    export__0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func jMenuItem1ActionPerformed_1(evt):
    while true:
        getSelectedWorkArea_0().autoMirror_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "centerJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onFiles_1(files):
    while true:
        self.logUtil.putF_3((J.jstrs("Reading: ") + J.jstr(files)), self, "onFiles")
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(files)):
                var document = DomHelper.getInstance_0().createDocument_1(files[index])
                if JThrowable.any_pending and JThrowable.pending != null: break
                var workAreaJPanel = WorkAreaJPanel.new().jinit_WorkAreaJPanel_2(WorkAreaDom.new().jinit_WorkAreaDom_1(document), getSize_0())
                if JThrowable.any_pending and JThrowable.pending != null: break
                workAreaJPanel.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 1))
                if JThrowable.any_pending and JThrowable.pending != null: break
                add_1(workAreaJPanel)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.fileJDialog.setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onFiles", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func newGraphics_0():
    while true:
        var newName = (J.jstrs("graphic") + J.jstr(MyFrame.numberOfWorkAreas))
        var dim = getSize_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var newDialog = NewWorkAreaJDialog.new().jinit_NewWorkAreaJDialog_4(self, false, dim, newName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LOGGING.contains_1(LOGGING.MENUEVENT):
            self.guiLog.put_4(self.commonStrings.EXCEPTION, self, "newJMenuItemActionPerformed", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func openGraphics_0():
    while true:
        self.logUtil.putF_3("Starting", self, "openImageJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.fileJDialog.setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LOGGING.contains_1(LOGGING.MENUEVENT):
            self.guiLog.put_4(self.commonStrings.EXCEPTION, self, "open", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func export__0():
    while true:
        var workAreaJPanel = self.jTabbedPane.getSelectedComponent_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var file = File.new().jinit_File_1((J.jstrs((J.jstrs((J.jstrs(MyFrame.SAVE_PATH) + J.jstrs("/"))) + J.jstrs(workAreaJPanel.getName_0()))) + J.jstrs(self.JAVAEXTENSION)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var document = workAreaJPanel.toDocument_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.logUtil.putF_3((J.jstrs("Export: ") + J.jstrs(DomHelper.getInstance_0().toString_1(document))), self, "exportJMenuItem1ActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.xslHelper.export__3(file, (J.jstrs((J.jstr(MyFrame.TEMPLATE_EXPORT_PATH) + J.jstrs("/"))) + J.jstrs(self.JAVA_TEMPLATE)), document)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LOGGING.contains_1(LOGGING.MENUEVENT):
            self.guiLog.put_4(self.commonStrings.EXCEPTION, self, "export", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func save_0():
    while true:
        var workAreaJPanel = self.jTabbedPane.getSelectedComponent_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        DomHelper.getInstance_0().save_2(File.new().jinit_File_1((J.jstrs((J.jstrs((J.jstrs(MyFrame.SAVE_PATH) + J.jstrs("/"))) + J.jstrs(workAreaJPanel.getName_0()))) + J.jstrs(self.SAVEEXTENSION))), workAreaJPanel.toDocument_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LOGGING.contains_1(LOGGING.MENUEVENT):
            self.guiLog.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.SAVE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onHashMap_1(hashMap):
    var angleIncrementInteger = hashMap.get_1(Integer.valueOf_1(0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var totalRotationInteger = hashMap.get_1(Integer.valueOf_1(1))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getSelectedWorkArea_0().autoRotate_2(J.d_intValue_0(angleIncrementInteger), J.d_intValue_0(totalRotationInteger))
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSelectedWorkArea_0():
    return self.jTabbedPane.getSelectedComponent_0()

func updateSelectedWorkArea_0():
    var numberOfTabs = self.jTabbedPane.getTabCount_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < numberOfTabs):
            var workAreaJPanel = self.jTabbedPane.getComponentAt_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            workAreaJPanel.deselect_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var workAreaJPanel = self.jTabbedPane.getSelectedComponent_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (workAreaJPanel != null):
        workAreaJPanel.select_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func add_1(newCanvasInterface):
    while true:
        MyFrame.numberOfWorkAreas = J.jint(MyFrame.numberOfWorkAreas + 1)
        if (MyFrame.numberOfWorkAreas == MyFrame.MAXWORKAREAS):
            JThrowable.jraise(Exception.new().jinit_Exception_0())
            break
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jTabbedPane.addTab_2(newCanvasInterface.getName_0(), newCanvasInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jTabbedPane.setSelectedComponent_1(newCanvasInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var animationThread = JThread.new().jinit_JThread_1(newCanvasInterface)
        if JThrowable.any_pending and JThrowable.pending != null: break
        animationThread.start_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        updateSelectedWorkArea_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LOGGING.contains_1(LOGGING.GRAPHICSCREATION):
            self.guiLog.put_4(self.commonStrings.EXCEPTION, self, "addNewCanvas", e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyPressed_1(keyEvent):
    getSelectedWorkArea_0().keyPressed_1(keyEvent)
    if JThrowable.any_pending and JThrowable.pending != null: return

func keyReleased_1(keyEvent):
    pass

func keyTyped_1(keyEvent):
    pass

static func main_1(args):
    jclinit_MyFrame()
    while true:
        AngleFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        SmallIntegerSingletonFactory.getInstance_0().init_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        MyFrame.new().jinit_MyFrame_0().show_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var logUtil = LogUtil.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        logUtil.put_4(CommonStrings.getInstance_0().EXCEPTION, null, "main", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon1 extends WindowAdapter:
    const jinterfaces_JAnon1 = " "
    const jclassname_JAnon1 = "JAnon1"
    var jouter = null
    static func jnew(o):
        var r = JAnon1.new()
        r.jouter = o
        return r
    func jfields_JAnon1():
        return self
    
    func windowClosing_1(evt):
        jouter.exitForm_1(evt)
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
        jouter.jButton2ActionPerformed_1(evt)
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
        jouter.saveJButtonActionPerformed_1(evt)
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
        jouter.jButton1ActionPerformed_1(evt)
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
        jouter.openJButtonActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon6 extends MouseAdapter:
    const jinterfaces_JAnon6 = " "
    const jclassname_JAnon6 = "JAnon6"
    var jouter = null
    static func jnew(o):
        var r = JAnon6.new()
        r.jouter = o
        return r
    func jfields_JAnon6():
        return self
    
    func mousePressed_1(evt):
        jouter.playJButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon7 extends MouseAdapter:
    const jinterfaces_JAnon7 = " "
    const jclassname_JAnon7 = "JAnon7"
    var jouter = null
    static func jnew(o):
        var r = JAnon7.new()
        r.jouter = o
        return r
    func jfields_JAnon7():
        return self
    
    func mousePressed_1(evt):
        jouter.stopJjButtonMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon8 extends ChangeListener:
    const jinterfaces_JAnon8 = " "
    const jclassname_JAnon8 = "JAnon8"
    var jouter = null
    static func jnew(o):
        var r = JAnon8.new()
        r.jouter = o
        return r
    func jfields_JAnon8():
        return self
    
    func stateChanged_1(evt):
        jouter.jTabbedPaneStateChanged_1(evt)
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
        jouter.fileJMenuActionPerformed_1(evt)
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
        jouter.newJMenuItemActionPerformed_1(evt)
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
        jouter.openJMenuItemActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon12 extends MouseAdapter:
    const jinterfaces_JAnon12 = " "
    const jclassname_JAnon12 = "JAnon12"
    var jouter = null
    static func jnew(o):
        var r = JAnon12.new()
        r.jouter = o
        return r
    func jfields_JAnon12():
        return self
    
    func mousePressed_1(evt):
        jouter.saveJMenuItemMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon13 extends ActionListener:
    const jinterfaces_JAnon13 = " "
    const jclassname_JAnon13 = "JAnon13"
    var jouter = null
    static func jnew(o):
        var r = JAnon13.new()
        r.jouter = o
        return r
    func jfields_JAnon13():
        return self
    
    func actionPerformed_1(evt):
        jouter.exportJMenuItem1ActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon14 extends ActionListener:
    const jinterfaces_JAnon14 = " "
    const jclassname_JAnon14 = "JAnon14"
    var jouter = null
    static func jnew(o):
        var r = JAnon14.new()
        r.jouter = o
        return r
    func jfields_JAnon14():
        return self
    
    func actionPerformed_1(evt):
        jouter.exitJMenuItemActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon15 extends MouseAdapter:
    const jinterfaces_JAnon15 = " "
    const jclassname_JAnon15 = "JAnon15"
    var jouter = null
    static func jnew(o):
        var r = JAnon15.new()
        r.jouter = o
        return r
    func jfields_JAnon15():
        return self
    
    func mousePressed_1(evt):
        jouter.zoomInJMenuItemMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon16 extends MouseAdapter:
    const jinterfaces_JAnon16 = " "
    const jclassname_JAnon16 = "JAnon16"
    var jouter = null
    static func jnew(o):
        var r = JAnon16.new()
        r.jouter = o
        return r
    func jfields_JAnon16():
        return self
    
    func mousePressed_1(evt):
        jouter.zoomOutJMenuItemMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon17 extends MouseAdapter:
    const jinterfaces_JAnon17 = " "
    const jclassname_JAnon17 = "JAnon17"
    var jouter = null
    static func jnew(o):
        var r = JAnon17.new()
        r.jouter = o
        return r
    func jfields_JAnon17():
        return self
    
    func mousePressed_1(evt):
        jouter.explodeAllJMenuItemMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon18 extends ActionListener:
    const jinterfaces_JAnon18 = " "
    const jclassname_JAnon18 = "JAnon18"
    var jouter = null
    static func jnew(o):
        var r = JAnon18.new()
        r.jouter = o
        return r
    func jfields_JAnon18():
        return self
    
    func actionPerformed_1(evt):
        jouter.frameJMenuActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon19 extends ActionListener:
    const jinterfaces_JAnon19 = " "
    const jclassname_JAnon19 = "JAnon19"
    var jouter = null
    static func jnew(o):
        var r = JAnon19.new()
        r.jouter = o
        return r
    func jfields_JAnon19():
        return self
    
    func actionPerformed_1(evt):
        jouter.centerJMenuItemActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon20 extends MouseAdapter:
    const jinterfaces_JAnon20 = " "
    const jclassname_JAnon20 = "JAnon20"
    var jouter = null
    static func jnew(o):
        var r = JAnon20.new()
        r.jouter = o
        return r
    func jfields_JAnon20():
        return self
    
    func mousePressed_1(evt):
        jouter.autoExplodeJMenuItemMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon21 extends ActionListener:
    const jinterfaces_JAnon21 = " "
    const jclassname_JAnon21 = "JAnon21"
    var jouter = null
    static func jnew(o):
        var r = JAnon21.new()
        r.jouter = o
        return r
    func jfields_JAnon21():
        return self
    
    func actionPerformed_1(evt):
        jouter.jMenuItem1ActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon22 extends MouseAdapter:
    const jinterfaces_JAnon22 = " "
    const jclassname_JAnon22 = "JAnon22"
    var jouter = null
    static func jnew(o):
        var r = JAnon22.new()
        r.jouter = o
        return r
    func jfields_JAnon22():
        return self
    
    func mousePressed_1(evt):
        jouter.autoRotateGenerationJMenuItemMousePressed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

