{-# OPTIONS_GHC -Wno-orphans #-}

module IDEffect where

import Clash.Prelude

createDomain vSystem{vName="Dom50", vPeriod=hzToPeriod 50e6}

topEntity ::
  Clock Dom50 ->
  Reset Dom50 ->
  Enable Dom50 ->
  Signal Dom50 (Unsigned 24) ->
  Signal Dom50 (Unsigned 1) ->
  Signal Dom50 (Unsigned 1) ->
  ( Signal Dom50 (Unsigned 24)
  , Signal Dom50 (Unsigned 1)
  , Signal Dom50 (Unsigned 1)
  )
topEntity = exposeClockResetEnable idEffect

{-# ANN topEntity
  (Synthesize
    { t_name = "idEffect"
    , t_inputs = [ PortName "CLK"
                 , PortName "RST"
                 , PortName "EN"
                 , PortName "DATAIN"
                 , PortName "READYIN"
                 , PortName "VALIDIN"
                 ]
    , t_output = 
      PortProduct "" 
        [ PortName "DATAOUT"
        , PortName "READYOUT"
        , PortName "VALIDOUT"
        ]
    }) #-}

{-# OPAQUE topEntity #-}

idEffect ::
  (HiddenClockResetEnable dom, KnownNat n) =>
  Signal dom (Unsigned n) ->
  Signal dom (Unsigned 1) ->
  Signal dom (Unsigned 1) ->
  ( Signal dom (Unsigned n)
  , Signal dom (Unsigned 1)
  , Signal dom (Unsigned 1)
  )
idEffect datain ready valid = (datain, ready, valid)

