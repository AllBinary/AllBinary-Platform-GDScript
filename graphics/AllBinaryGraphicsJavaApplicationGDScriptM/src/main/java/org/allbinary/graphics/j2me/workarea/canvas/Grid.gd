# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.canvas
class_name Grid
extends JObject

const jinterfaces_Grid = " "
const jclassname_Grid = "org.allbinary.graphics.j2me.workarea.canvas.Grid"
var grid = null
var isGridOn = true
var isGridPossible = false
var zoom = 3
var isChanged = true

func jfields_Grid():
    return self

func jinit_Grid_0():
    super.jinit_JObject_0()
    self.jfields_Grid()
    pass
    return self

func jinit_Grid_1(grid):
    super.jinit_JObject_0()
    self.jfields_Grid()
    self.grid = grid.grid
    showGrid_1(grid.isGridOn)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.isGridPossible = grid.isGridPossible
    setZoom_1(grid.getZoom_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isGridOn_0():
    return self.isGridOn

func isGridPossible_0():
    return self.isGridPossible

func getGrid_0():
    return self.grid

func getZoom_0():
    return self.zoom

func showGrid_1(value):
    self.isGridOn = value

func setZoom_1(zoom):
    self.zoom = zoom
    if (self.zoom < 1):
        zoom = 1
    self.isChanged = true

