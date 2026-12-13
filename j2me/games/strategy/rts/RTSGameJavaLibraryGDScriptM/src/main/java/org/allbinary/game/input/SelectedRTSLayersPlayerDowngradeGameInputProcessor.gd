# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name SelectedRTSLayersPlayerDowngradeGameInputProcessor
extends SelectedRTSLayersPlayerGameInputProcessor

const jinterfaces_SelectedRTSLayersPlayerDowngradeGameInputProcessor = " "
const jclassname_SelectedRTSLayersPlayerDowngradeGameInputProcessor = "org.allbinary.game.input.SelectedRTSLayersPlayerDowngradeGameInputProcessor"

func jfields_SelectedRTSLayersPlayerDowngradeGameInputProcessor():
    return self

func jinit_SelectedRTSLayersPlayerDowngradeGameInputProcessor_1(selectedRTSLayersPlayerGameInput):
    super.jinit_SelectedRTSLayersPlayerGameInputProcessor_1(selectedRTSLayersPlayerGameInput)
    self.jfields_SelectedRTSLayersPlayerDowngradeGameInputProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.selectedRTSLayersPlayerGameInput.downgrade_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

