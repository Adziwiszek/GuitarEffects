{-# OPTIONS_GHC -Wno-orphans #-}

module Overdrive where

import Clash.Prelude

createDomain vSystem {vName = "Dom50", vPeriod = hzToPeriod 50e6}

topEntity ::
  "clk" ::: Clock Dom50 ->
  "RST" ::: Reset Dom50 ->
  "EN" ::: Enable Dom50 ->
  "DATAIN" ::: Signal Dom50 (Signed 24) ->
  "READYIN" ::: Signal Dom50 Bit ->
  "VALIDIN" ::: Signal Dom50 Bit ->
  "MAXVAL" ::: Signal Dom50 (Signed 24) ->
  ( "DATAOUT" ::: Signal Dom50 (Signed 24),
    "READYOUT" ::: Signal Dom50 Bit,
    "VALIDOUT" ::: Signal Dom50 Bit
  )
topEntity = exposeClockResetEnable overdrive

{-# ANN
  topEntity
  ( Synthesize
      { t_name = "overdrive",
        t_inputs =
          [ PortName "CLK",
            PortName "RST",
            PortName "EN",
            PortName "DATAIN",
            PortName "READYIN",
            PortName "VALIDIN",
            PortName "MAXVAL"
          ],
        t_output =
          PortProduct
            ""
            [ PortName "DATAOUT",
              PortName "READYOUT",
              PortName "VALIDOUT"
            ]
      }
  )
  #-}
{-# OPAQUE topEntity #-}

data Polarity = High | Low

newtype Active (p :: Polarity) = MkActive{ activeLevel :: Bit }
  deriving (Show, Eq, Ord, Generic, NFDataX, BitPack)

active :: Bit -> Active p
active = MkActive

limit :: (KnownNat n) => Signed n -> Signed n -> Signed n
limit lim inp =
  if inp > lim'
    then lim'
    else
      if inp < -lim'
        then -lim'
        else inp
  where
    lim' = abs lim

overdrive ::
  (HiddenClockResetEnable dom, KnownNat n) =>
  Signal dom (Signed n) ->
  Signal dom Bit ->
  Signal dom Bit ->
  Signal dom (Signed n) ->
  ( Signal dom (Signed n),
    Signal dom Bit,
    Signal dom Bit
  )
overdrive sink_data source_ready sink_valid lim = 
  (source_data, sink_ready, source_valid)
  where
    source_data = register 0 $ limit <$> lim <*> sink_data

    not_source_valid = boolToBit . not . bitToBool <$> source_valid
    sink_ready = (.|.) <$> source_ready <*> not_source_valid
                  
    source_valid = sink_valid <*> sink_ready <*> source_ready <$>
                   register 0 $ change_valid

    change_valid 1 1 _ = 1
    change_valid _ _ 1 = 0
    change_valid _ _ _ = 0
