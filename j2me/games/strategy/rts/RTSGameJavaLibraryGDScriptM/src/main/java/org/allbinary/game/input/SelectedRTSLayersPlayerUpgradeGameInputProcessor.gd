# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name SelectedRTSLayersPlayerUpgradeGameInputProcessor
extends SelectedRTSLayersPlayerGameInputProcessor

const jinterfaces_SelectedRTSLayersPlayerUpgradeGameInputProcessor = " "
const jclassname_SelectedRTSLayersPlayerUpgradeGameInputProcessor = "org.allbinary.game.input.SelectedRTSLayersPlayerUpgradeGameInputProcessor"

func jfields_SelectedRTSLayersPlayerUpgradeGameInputProcessor():
    return self

func jinit_SelectedRTSLayersPlayerUpgradeGameInputProcessor_1(selectedRTSLayersPlayerGameInput):
    super.jinit_SelectedRTSLayersPlayerGameInputProcessor_1(selectedRTSLayersPlayerGameInput)
    self.jfields_SelectedRTSLayersPlayerUpgradeGameInputProcessor()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func processEvent_2(allbinaryLayerManager, gameKeyEvent):
    self.selectedRTSLayersPlayerGameInput.upgrade_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

