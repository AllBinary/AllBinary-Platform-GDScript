# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name ImageAnalysisResultsJPanel
extends JPanel

const jinterfaces_ImageAnalysisResultsJPanel = " "
const jclassname_ImageAnalysisResultsJPanel = "org.allbinary.image.gui.ImageAnalysisResultsJPanel"
var avgBlueJTextField = null
var avgGreenJTextField = null
var avgRedJTextField = null
var jComboBox1 = null
var jLabel1 = null
var jLabel10 = null
var jLabel11 = null
var jLabel12 = null
var jLabel13 = null
var jLabel2 = null
var jLabel3 = null
var jLabel4 = null
var jLabel5 = null
var jLabel6 = null
var jLabel7 = null
var jLabel8 = null
var jLabel9 = null
var matchingPixelsJTextField = null
var maxBlueJTextField = null
var maxGreenJTextField = null
var maxRedJTextField = null
var minBlueJTextField = null
var minGreenJTextField = null
var minRedJTextField = null
var percentMatchingJTextField = null
var totalPixelsJTextField = null

func jfields_ImageAnalysisResultsJPanel():
    return self

func jinit_ImageAnalysisResultsJPanel_1(imageAnalysisResultsArray):
    super.jinit_JPanel_0()
    self.jfields_ImageAnalysisResultsJPanel()
    initComponents_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var imageAnalysisResults = imageAnalysisResultsArray[0]
    updateImageColorRangeResults_1(imageAnalysisResults)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func initComponents_0():
    self.jLabel1 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.percentMatchingJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalPixelsJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.matchingPixelsJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jComboBox1 = JComboBox.new().jinit_JComboBox_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel7 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgRedJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgGreenJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgBlueJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minGreenJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel8 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel9 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel10 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minRedJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minBlueJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel11 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel12 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel13 = JLabel.new().jinit_JLabel_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxRedJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxGreenJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxBlueJTextField = JTextField.new().jinit_JTextField_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel1.setText_1("Matching Pixels:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel2.setText_1("Total Pixels:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel3.setText_1("Percent Matching:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.percentMatchingJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalPixelsJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.matchingPixelsJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jComboBox1.setModel_1(DefaultComboBoxModel.new().jinit_DefaultComboBoxModel_1([CommonPhoneStrings.getInstance_0().ONE]))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jComboBox1.setEnabled_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel4.setText_1("Image:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel5.setText_1("Average Red:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel6.setText_1("Average Green:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel7.setText_1("Average Blue:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgRedJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgGreenJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgBlueJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minGreenJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel8.setText_1("Min Red:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel9.setText_1("Min Green:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel10.setText_1("Min Blue:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minRedJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minBlueJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel11.setText_1("Max Red:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel12.setText_1("Max Green:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.jLabel13.setText_1("Max Blue:")
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxRedJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxGreenJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxBlueJTextField.setEditable_1(false)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var layout = GroupLayout.new().jinit_GroupLayout_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setLayout_1(layout)
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setHorizontalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addContainerGap_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.jLabel3).addComponent_1(self.jLabel2).addComponent_1(self.jLabel1).addComponent_1(self.jLabel5).addComponent_1(self.jLabel6).addComponent_1(self.jLabel7).addComponent_1(self.jLabel4)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.jComboBox1, GroupLayout.PREFERRED_SIZE, 81, GroupLayout.PREFERRED_SIZE).addComponent_4(self.avgBlueJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent_4(self.avgGreenJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent_4(self.avgRedJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent_4(self.totalPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent_4(self.percentMatchingJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE).addComponent_4(self.matchingPixelsJTextField, GroupLayout.DEFAULT_SIZE, 81, Short.MAX_VALUE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_1(self.jLabel12).addComponent_1(self.jLabel13).addComponent_1(self.jLabel8).addComponent_1(self.jLabel9).addComponent_1(self.jLabel10).addComponent_1(self.jLabel11)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addComponent_4(self.minRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent_4(self.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent_4(self.minGreenJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent_4(self.minBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent_4(self.maxRedJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE).addComponent_4(self.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, 82, GroupLayout.PREFERRED_SIZE)).addContainerGap_2(18, Short.MAX_VALUE)))
    if JThrowable.any_pending and JThrowable.pending != null: return
    layout.setVerticalGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.LEADING).addGroup_1(layout.createSequentialGroup_0().addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel4).addComponent_4(self.jComboBox1, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel1).addComponent_4(self.matchingPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel8).addComponent_4(self.minRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel2).addComponent_4(self.totalPixelsJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel9).addComponent_4(self.minGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel3).addComponent_4(self.percentMatchingJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel10).addComponent_4(self.minBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel5).addComponent_4(self.avgRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel11).addComponent_4(self.maxRedJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel6).addComponent_4(self.avgGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_4(self.maxGreenJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel12)).addPreferredGap_1(LayoutStyle.ComponentPlacement.RELATED).addGroup_1(layout.createParallelGroup_1(GroupLayout.Alignment.BASELINE).addComponent_1(self.jLabel7).addComponent_4(self.avgBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE).addComponent_1(self.jLabel13).addComponent_4(self.maxBlueJTextField, GroupLayout.PREFERRED_SIZE, GroupLayout.DEFAULT_SIZE, GroupLayout.PREFERRED_SIZE))))
    if JThrowable.any_pending and JThrowable.pending != null: return

func updateImageColorRangeResults_1(imageAnalysisResults):
    var imageColorRangeResults = imageAnalysisResults.getImageColorRangeResults_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.matchingPixelsJTextField.setText_1(J.d_toString_0(imageColorRangeResults.getMatchingPixelsChecked_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalPixelsJTextField.setText_1(J.d_toString_0(imageColorRangeResults.getTotalPixelsChecked_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.percentMatchingJTextField.setText_1(J.d_toString_0(float(imageColorRangeResults.getPercent_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var imageColorResults = imageAnalysisResults.getImageColorResults_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgRedJTextField.setText_1(J.d_toString_0(float(imageColorResults.getColorAverage_0().getAvgRed_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgGreenJTextField.setText_1(J.d_toString_0(float(imageColorResults.getColorAverage_0().getAvgGreen_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.avgBlueJTextField.setText_1(J.d_toString_0(float(imageColorResults.getColorAverage_0().getAvgBlue_0())))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minRedJTextField.setText_1(J.d_toString_0(imageColorResults.getColorRange_0().getMinRed_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minGreenJTextField.setText_1(J.d_toString_0(imageColorResults.getColorRange_0().getMinGreen_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.minBlueJTextField.setText_1(J.d_toString_0(imageColorResults.getColorRange_0().getMinBlue_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxRedJTextField.setText_1(J.d_toString_0(imageColorResults.getColorRange_0().getMaxRed_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxGreenJTextField.setText_1(J.d_toString_0(imageColorResults.getColorRange_0().getMaxGreen_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.maxBlueJTextField.setText_1(J.d_toString_0(imageColorResults.getColorRange_0().getMaxBlue_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return

