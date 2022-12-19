def volume = 1.0f32
def fs = 44100i32
def standard_pitch = 440.0f32

def duration_to_num_samples (duration: f32): i64 =
    i64.f32 (f32.i32 fs * duration)

def clamp min max = f32.max min <-< f32.min max

def note (num_samples: i64) (i: f32): []f32 =
  let pitch = standard_pitch * 2 ** (i/12)
  in tabulate num_samples (\k -> volume * f32.sin (2 * f32.pi * f32.i64 k * pitch / f32.i32 fs))

def a_note = note (duration_to_num_samples 1.0) 0

def play [n] (samples: [n]f32): [n]i8 =
  samples
  |> map ((*) (f32.i8 i8.highest))
  |> map (clamp (f32.i8 i8.lowest) (f32.i8 i8.highest))
  |> map i8.f32

-- def main duration =
--   let duration = duration_to_num_samples duration
--   in note duration 3
--           ++ note duration 5
--           ++ note duration 7
--           ++ note duration 3
--           ++ map3 (\x y z -> x + y + z) (note duration 3) (note duration 7) (note duration 10)
--           |> play

def main duration =
  let duration = duration_to_num_samples duration
  in note duration 0
     |> play
