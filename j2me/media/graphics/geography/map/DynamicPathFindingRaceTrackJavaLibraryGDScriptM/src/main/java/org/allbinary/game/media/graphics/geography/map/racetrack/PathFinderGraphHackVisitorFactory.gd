# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
class_name PathFinderGraphHackVisitorFactory
extends PathFinderGraphVisitorFactoryBase

const jinterfaces_PathFinderGraphHackVisitorFactory = " "
const jclassname_PathFinderGraphHackVisitorFactory = "org.allbinary.game.media.graphics.geography.map.racetrack.PathFinderGraphHackVisitorFactory"
var edgeMinimum = 0
var minPathWeight = 0
var maxPathWeight = 0

func jfields_PathFinderGraphHackVisitorFactory():
    return self

func jinit_PathFinderGraphHackVisitorFactory_3(edgeMinimum, minPathWeight, maxPathWeight):
    super.jinit_PathFinderGraphVisitorFactoryBase_0()
    self.jfields_PathFinderGraphHackVisitorFactory()
    self.edgeMinimum = edgeMinimum
    self.minPathWeight = minPathWeight
    self.maxPathWeight = maxPathWeight
    return self

func getInstance_1(geographicMapInterface):
    return PathFinderGraphHackVisitor.new().jinit_PathFinderGraphHackVisitor_4(geographicMapInterface, self.edgeMinimum, self.minPathWeight, self.maxPathWeight)

