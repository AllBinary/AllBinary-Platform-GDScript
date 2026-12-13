# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name ImageToolJFrame
extends JFrame

const jinterfaces_ImageToolJFrame = " FileJDialogListenerInterface "
const jclassname_ImageToolJFrame = "org.allbinary.image.gui.ImageToolJFrame"
var logUtil = null
var commonStrings = null
var fileJDialog = null
var imageProcessorInput = null
var analysisActionJDialog = null
var analyzeJMenuItem = null
var blueJLabel = null
var colorRangeJLabel = null
var createStripImageJMenuItem = null
var fileJMenu = null
var generateSpriteSplitterMenuItem = null
var generateRotationMenuItem = null
var generateMirrorSpriteMenuItem = null
var generateRotationSpriteJMenuItem = null
var greenJLabel = null
var jPanel1 = null
var mainJMenuBar = null
var maxBlueJTextField = null
var maxGreenJTextField = null
var maxJLabel = null
var maxRedJTextField = null
var minBlueJTextField = null
var minGreenJTextField = null
var minJLabel = null
var minRedJTextField = null
var mirrorJMenuItem = null
var okJButton = null
var openImageJMenuItem = null
var processingJMenu = null
var redJLabel = null
var scaleImagesJMenuItem = null
var canvasImagesJMenuItem = null
var createIconImagesJMenuItem = null
var titleJLabel = null
static var imageProcessorInputCompositeInterface = null
static func jget_imageProcessorInputCompositeInterface():
    return imageProcessorInputCompositeInterface
static func jset_imageProcessorInputCompositeInterface(value):
    imageProcessorInputCompositeInterface = value
    return value

func jfields_ImageToolJFrame():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ImageToolJFrame_0():
    super.jinit_JFrame_0()
    self.jfields_ImageToolJFrame()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var commonPhoneStrings = CommonPhoneStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setSize_2(640, 480)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getMaxRedJTextField_0().setText_1("255")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getMaxGreenJTextField_0().setText_1("255")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getMaxBlueJTextField_0().setText_1("255")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getMinRedJTextField_0().setText_1(commonPhoneStrings.ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getMinGreenJTextField_0().setText_1(commonPhoneStrings.ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getMinBlueJTextField_0().setText_1(commonPhoneStrings.ZERO)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.fileJDialog = FileJDialog.new().jinit_FileJDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.fileJDialog.addFinishedListener_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.analysisActionJDialog = JDialog.new().jinit_JDialog_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorRangeJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.redJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.greenJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blueJLabel = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minRedJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxRedJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxGreenJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minBlueJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxBlueJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton = JButton.new().jinit_JButton_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minGreenJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1 = JPanel.new().jinit_JPanel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJMenuBar = JMenuBar.new().jinit_JMenuBar_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openImageJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu = JMenu.new().jinit_JMenu_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.analyzeJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateSpriteSplitterMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateRotationMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateMirrorSpriteMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateRotationSpriteJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.createStripImageJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mirrorJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.scaleImagesJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasImagesJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.createIconImagesJMenuItem = JMenuItem.new().jinit_JMenuItem_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.analysisActionJDialog.setMinimumSize_1(Dimension.new().jinit_Dimension_2(350, 250))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.titleJLabel.setText_1("              Color At Action Options            ")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.colorRangeJLabel.setText_1("Color Range")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.redJLabel.setText_1("Red:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minJLabel.setText_1("Minimum")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxJLabel.setText_1("Maximum")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.greenJLabel.setText_1("Green:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.blueJLabel.setText_1("Blue:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.setText_1("OK")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.okJButton.addActionListener_1(ImageToolJFrame.JAnon1.jnew(self).jinit_ActionListener_0().jfields_JAnon1())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var analysisActionJDialogLayout = GroupLayout.new().jinit_GroupLayout_1(self.analysisActionJDialog.getContentPane_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.analysisActionJDialog.getContentPane_0().setLayout_1(analysisActionJDialogLayout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    analysisActionJDialogLayout.setHorizontalGroup_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(analysisActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(analysisActionJDialogLayout.createSequentialGroup_0().add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(self.blueJLabel).add_1(self.greenJLabel).add_1(self.redJLabel).add_1(self.colorRangeJLabel)).add_3(29, 29, 29).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_5(org.jdesktop.layout.GroupLayout.TRAILING, self.minJLabel, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, 58, Short.MAX_VALUE).add_1(analysisActionJDialogLayout.createParallelGroup_2(org.jdesktop.layout.GroupLayout.TRAILING, false).add_2(org.jdesktop.layout.GroupLayout.LEADING, self.minBlueJTextField).add_2(org.jdesktop.layout.GroupLayout.LEADING, self.minGreenJTextField).add_5(org.jdesktop.layout.GroupLayout.LEADING, self.minRedJTextField, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, 42, Short.MAX_VALUE).add_2(org.jdesktop.layout.GroupLayout.LEADING, self.okJButton))).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.TRAILING).add_2(org.jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup_0().add_1(analysisActionJDialogLayout.createParallelGroup_2(org.jdesktop.layout.GroupLayout.TRAILING, false).add_2(org.jdesktop.layout.GroupLayout.LEADING, self.maxRedJTextField).add_2(org.jdesktop.layout.GroupLayout.LEADING, analysisActionJDialogLayout.createSequentialGroup_0().add_3(1, 1, 1).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(self.maxBlueJTextField).add_4(self.maxGreenJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, 43, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE)))).addPreferredGap_3(org.jdesktop.layout.LayoutStyle.RELATED, 17, Short.MAX_VALUE)).add_5(org.jdesktop.layout.GroupLayout.LEADING, self.maxJLabel, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, 61, Short.MAX_VALUE)).addContainerGap_0()).add_2(org.jdesktop.layout.GroupLayout.TRAILING, analysisActionJDialogLayout.createSequentialGroup_0().add_1(self.titleJLabel).add_3(25, 25, 25)))))
    if JThrowable.any_pending and JThrowable.pending != null: return
    analysisActionJDialogLayout.setVerticalGroup_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.LEADING).add_1(analysisActionJDialogLayout.createSequentialGroup_0().add_1(self.titleJLabel).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.BASELINE).add_1(self.minJLabel).add_1(self.colorRangeJLabel).add_1(self.maxJLabel)).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.TRAILING).add_1(self.redJLabel).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.BASELINE).add_4(self.minRedJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_4(self.maxRedJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.TRAILING).add_1(self.greenJLabel).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.BASELINE).add_4(self.minGreenJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_4(self.maxGreenJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE))).addPreferredGap_1(org.jdesktop.layout.LayoutStyle.RELATED).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.TRAILING).add_1(self.blueJLabel).add_1(analysisActionJDialogLayout.createParallelGroup_1(org.jdesktop.layout.GroupLayout.BASELINE).add_4(self.minBlueJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE).add_4(self.maxBlueJTextField, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE, org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, org.jdesktop.layout.GroupLayout.PREFERRED_SIZE))).add_3(16, 16, 16).add_1(self.okJButton).addContainerGap_2(org.jdesktop.layout.GroupLayout.DEFAULT_SIZE, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    setDefaultCloseOperation_1(WindowConstants.EXIT_ON_CLOSE)
    if JThrowable.any_pending and JThrowable.pending != null: return
    getContentPane_0().setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jPanel1.setLayout_1(GridLayout.new().jinit_GridLayout_2(1, 0))
    if JThrowable.any_pending and JThrowable.pending != null: return
    getContentPane_0().add_1(self.jPanel1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.setText_1("File")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.addActionListener_1(ImageToolJFrame.JAnon2.jnew(self).jinit_ActionListener_0().jfields_JAnon2())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openImageJMenuItem.setText_1("Open")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.openImageJMenuItem.addActionListener_1(ImageToolJFrame.JAnon3.jnew(self).jinit_ActionListener_0().jfields_JAnon3())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fileJMenu.add_1(self.openImageJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJMenuBar.add_1(self.fileJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.setText_1("Processing")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.addActionListener_1(ImageToolJFrame.JAnon4.jnew(self).jinit_ActionListener_0().jfields_JAnon4())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.analyzeJMenuItem.setText_1("Image Analyze")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.analyzeJMenuItem.addActionListener_1(ImageToolJFrame.JAnon5.jnew(self).jinit_ActionListener_0().jfields_JAnon5())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.analyzeJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateMirrorSpriteMenuItem.setText_1("Mirror Sprite Generator")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateMirrorSpriteMenuItem.addActionListener_1(ImageToolJFrame.JAnon6.jnew(self).jinit_ActionListener_0().jfields_JAnon6())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.generateMirrorSpriteMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateRotationSpriteJMenuItem.setText_1("Rotation Sprite Generator")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateRotationSpriteJMenuItem.addActionListener_1(ImageToolJFrame.JAnon7.jnew(self).jinit_ActionListener_0().jfields_JAnon7())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.generateRotationSpriteJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateSpriteSplitterMenuItem.setText_1("Sprite Splitter Generator")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateSpriteSplitterMenuItem.addActionListener_1(ImageToolJFrame.JAnon8.jnew(self).jinit_ActionListener_0().jfields_JAnon8())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.generateSpriteSplitterMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateRotationMenuItem.setText_1("Rotate Image Generator")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.generateRotationMenuItem.addActionListener_1(ImageToolJFrame.JAnon9.jnew(self).jinit_ActionListener_0().jfields_JAnon9())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.generateRotationMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.createStripImageJMenuItem.setText_1("Multi Image Unifier")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.createStripImageJMenuItem.addActionListener_1(ImageToolJFrame.JAnon10.jnew(self).jinit_ActionListener_0().jfields_JAnon10())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.createStripImageJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mirrorJMenuItem.setText_1("Mirror Image(s)")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mirrorJMenuItem.addActionListener_1(ImageToolJFrame.JAnon11.jnew(self).jinit_ActionListener_0().jfields_JAnon11())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.mirrorJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.scaleImagesJMenuItem.setText_1("Scale Image(s)")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.scaleImagesJMenuItem.addActionListener_1(ImageToolJFrame.JAnon12.jnew(self).jinit_ActionListener_0().jfields_JAnon12())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.scaleImagesJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasImagesJMenuItem.setText_1("Canvas Image(s)")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.canvasImagesJMenuItem.addActionListener_1(ImageToolJFrame.JAnon13.jnew(self).jinit_ActionListener_0().jfields_JAnon13())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.canvasImagesJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.createIconImagesJMenuItem.setText_1("Create Icon Image(s)")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.createIconImagesJMenuItem.addActionListener_1(ImageToolJFrame.JAnon14.jnew(self).jinit_ActionListener_0().jfields_JAnon14())
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.processingJMenu.add_1(self.createIconImagesJMenuItem)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.mainJMenuBar.add_1(self.processingJMenu)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setJMenuBar_1(self.mainJMenuBar)
    if JThrowable.any_pending and JThrowable.pending != null: return
    pack_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func createStripImageJMenuItemActionPerformed_1(evt):
    while true:
        var imageUnifierJPanel = ImageUnifierJPanel.new().jinit_ImageUnifierJPanel_1(self.imageProcessorInput)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(imageUnifierJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = imageUnifierJPanel
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "createStripImageJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func okJButtonActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3("Starting", self, "okJButtonActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var imageAnalysisResultsArray = ImageAnalysis.getInstance_0().process_2(self.imageProcessorInput.getBufferedImageArray_0(), getColorRangeInterface_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(ImageAnalysisResultsJPanel.new().jinit_ImageAnalysisResultsJPanel_1(imageAnalysisResultsArray))
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.analysisActionJDialog.setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = null
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "okJButtonActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func processingJMenuActionPerformed_1(evt):
    pass

func openImageJMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3("Starting", self, "openImageJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.fileJDialog.setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "openImageJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func onFiles_1(files):
    while true:
        self.logUtil.putF_3((J.jstrs((J.jstrs("Reading ") + J.jstr(J.jlen(files)))) + J.jstrs(" files.")), self, "onFiles")
        if JThrowable.any_pending and JThrowable.pending != null: break
        Arrays.sort_2(files, ImageToolJFrame.JAnon15.jnew(self).jinit_Comparator_0().jfields_JAnon15())
        if JThrowable.any_pending and JThrowable.pending != null: break
        var bufferedImageArray = J.jnewarray(J.jlen(files), null)
        if true:
            var index = 0
            while (index < J.jlen(files)):
                bufferedImageArray[index] = ImageIO.read_1(files[index])
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (bufferedImageArray[index] == null):
                    JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Unable to read file: ") + J.jstr(files[index].getPath_0()))))
                    break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.imageProcessorInput = ImageProcessorInput.new().jinit_ImageProcessorInput_2(files, bufferedImageArray)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.fileJDialog.setVisible_1(false)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (ImageToolJFrame.imageProcessorInputCompositeInterface != null):
            ImageToolJFrame.imageProcessorInputCompositeInterface.setImageProcessorInput_1(self.imageProcessorInput)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "onFiles", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func fileJMenuActionPerformed_1(evt):
    pass

func analyzeJMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3("Starting", self, "analyzeJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.analysisActionJDialog.setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "analyzeJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func generateRotationSpriteJMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3("Starting", self, "generateRotationSpriteJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var spriteImageJPanel = RotationSpriteImageJPanel.new().jinit_RotationSpriteImageJPanel_1(self.imageProcessorInput)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(spriteImageJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateRotationSpriteJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func generateSpriteSplitterMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3("Starting", self, "generateRotationSpriteJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var imageJPanel = SpriteSplitterImageJPanel.new().jinit_SpriteSplitterImageJPanel_1(self.imageProcessorInput)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(imageJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = imageJPanel
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateRotationMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func generateRotationMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3("Starting", self, "generateRotationSpriteJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rotationImageJPanel = RotationImageJPanel.new().jinit_RotationImageJPanel_1(self.imageProcessorInput)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(rotationImageJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = rotationImageJPanel
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateRotationMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func scaleImagesJMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "scaleImagesJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resizeImageJPanel = ResizeImageJPanel.new().jinit_ResizeImageJPanel_1(self.imageProcessorInput)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(resizeImageJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "scaleImagesJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func createIconsJMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "createIconsJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var createIconImagesJPanel = CreateIconImagesJPanel.new().jinit_CreateIconImagesJPanel_1(self.imageProcessorInput)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(createIconImagesJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = createIconImagesJPanel
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "scaleImagesJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func canvasImagesJMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3(self.commonStrings.START, self, "canvasImagesJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var resizeImageJPanel = CanvasImageJPanel.new().jinit_CanvasImageJPanel_1(self.imageProcessorInput)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(resizeImageJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = resizeImageJPanel
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "scaleImagesJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func generateMirrorSpriteMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3("Starting", self, "generateMirrorSpriteJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var spriteImageJPanel = MirrorSpriteImageJPanel.new().jinit_MirrorSpriteImageJPanel_1(self.imageProcessorInput)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(spriteImageJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = spriteImageJPanel
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateMirrorSpriteJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func mirrorJMenuItemActionPerformed_1(evt):
    while true:
        self.logUtil.putF_3("Starting", self, "generateMirrorJMenuItemActionPerformed")
        if JThrowable.any_pending and JThrowable.pending != null: break
        var mirrorImageJPanel = MirrorImageJPanel.new().jinit_MirrorImageJPanel_1(self.imageProcessorInput)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.removeAll_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.add_1(mirrorImageJPanel)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.jPanel1.updateUI_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        ImageToolJFrame.imageProcessorInputCompositeInterface = mirrorImageJPanel
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "generateMirrorJMenuItemActionPerformed", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getColorRangeInterface_0():
    var colorRangeInterface = ColorRange.new().jinit_ColorRange_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    colorRangeInterface.setMinRed_1(J.d_intValue_0(getMinRedJTextField_0().getText_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    colorRangeInterface.setMaxRed_1(J.d_intValue_0(getMaxRedJTextField_0().getText_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    colorRangeInterface.setMinGreen_1(J.d_intValue_0(getMinGreenJTextField_0().getText_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    colorRangeInterface.setMaxGreen_1(J.d_intValue_0(getMaxGreenJTextField_0().getText_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    colorRangeInterface.setMinBlue_1(J.d_intValue_0(getMinBlueJTextField_0().getText_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    colorRangeInterface.setMaxBlue_1(J.d_intValue_0(getMaxBlueJTextField_0().getText_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return colorRangeInterface

func getMaxBlueJTextField_0():
    return self.maxBlueJTextField

func setMaxBlueJTextField_1(maxBlueJTextField):
    self.maxBlueJTextField = self.maxBlueJTextField

func getMaxGreenJTextField_0():
    return self.maxGreenJTextField

func setMaxGreenJTextField_1(maxGreenJTextField):
    self.maxGreenJTextField = self.maxGreenJTextField

func getMaxRedJTextField_0():
    return self.maxRedJTextField

func setMaxRedJTextField_1(maxRedJTextField):
    self.maxRedJTextField = self.maxRedJTextField

func getMinBlueJTextField_0():
    return self.minBlueJTextField

func setMinBlueJTextField_1(minBlueJTextField):
    self.minBlueJTextField = self.minBlueJTextField

func getMinGreenJTextField_0():
    return self.minGreenJTextField

func setMinGreenJTextField_1(minGreenJTextField):
    self.minGreenJTextField = self.minGreenJTextField

func getMinRedJTextField_0():
    return self.minRedJTextField

func setMinRedJTextField_1(minRedJTextField):
    self.minRedJTextField = self.minRedJTextField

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
        jouter.fileJMenuActionPerformed_1(evt)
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
        jouter.openImageJMenuItemActionPerformed_1(evt)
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
        jouter.processingJMenuActionPerformed_1(evt)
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
        jouter.analyzeJMenuItemActionPerformed_1(evt)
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
        jouter.generateMirrorSpriteMenuItemActionPerformed_1(evt)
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
        jouter.generateRotationSpriteJMenuItemActionPerformed_1(evt)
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
        jouter.generateSpriteSplitterMenuItemActionPerformed_1(evt)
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
        jouter.generateRotationMenuItemActionPerformed_1(evt)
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
        jouter.createStripImageJMenuItemActionPerformed_1(evt)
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
        jouter.mirrorJMenuItemActionPerformed_1(evt)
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
        jouter.scaleImagesJMenuItemActionPerformed_1(evt)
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
        jouter.canvasImagesJMenuItemActionPerformed_1(evt)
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
        jouter.createIconsJMenuItemActionPerformed_1(evt)
        if JThrowable.any_pending and JThrowable.pending != null: return

class JAnon15 extends Comparator:
    const jinterfaces_JAnon15 = " "
    const jclassname_JAnon15 = "JAnon15"
    var jouter = null
    static func jnew(o):
        var r = JAnon15.new()
        r.jouter = o
        return r
    func jfields_JAnon15():
        return self
    
    func compare_2(file1, file2):
        var fileNameIndexValue1 = extractIndexNumberIfAnyFromFileName_1(file1.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        var fileNameIndexValue2 = extractIndexNumberIfAnyFromFileName_1(file2.getName_0())
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return (((int(fileNameIndexValue1 - fileNameIndexValue2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    
    func extractIndexNumberIfAnyFromFileName_1(name):
        var i = 0
        while true:
            var start = (J.s_lastIndexOf_1(name, 95) + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var end = J.s_lastIndexOf_1(name, 46)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var number = J.s_substring_2(name, start, end)
            if JThrowable.any_pending and JThrowable.pending != null: break
            i = Integer.parseInt_1(number)
            if JThrowable.any_pending and JThrowable.pending != null: break
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            i = 0
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return i

