def volume = 0.5f32

def output_hz = 44100i64

def standard_pitch = 440.0f32

def pitch (i: i64): f32 =
  standard_pitch * 2 ** (f32.i64 i/12)

def num_samples (duration: f32): i64 =
  i64.f32 (f32.i64 output_hz * duration)

def sample (p: f32) (i: i64): f32 =
  volume * f32.sin (2 * f32.pi * f32.i64 i * p / f32.i64 output_hz)

def note (duration: f32) (i: i64): []f32 =
  let p = pitch i
  let n = num_samples duration
  let n' = f32.floor (f32.i64 n / (f32.i64 output_hz / p)) * (f32.i64 output_hz / p)
           |> f32.round
           |> i64.f32
  in tabulate n' (sample p) ++ replicate (n % n') 0.0

def break (duration: f32): []f32 =
  replicate (num_samples duration) 0.0

def clamp min max = f32.max min <-< f32.min max

def play [n] (samples: [n]f32): [n]i8 =
  samples
  |> map ((*) (f32.i8 i8.highest))
  |> map (clamp (f32.i8 i8.lowest) (f32.i8 i8.highest))
  |> map i8.f32

def main =
  note 0.5 3
       ++ break 0.2
       ++ note 0.5 5
       ++ break 0.2
       |> play

-- > :audio main
