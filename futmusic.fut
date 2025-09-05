def output_hz = 44100i64
def standard_pitch = 440.0f32

def pitch (i: i64): f32 =
  standard_pitch * 2 ** (f32.i64 i/12)

def num_samples (duration: f32): i64 =
  i64.f32 (f32.i64 output_hz * duration)

def sample (p: f32) (i: i64): f32 =
  f32.sin (2 * f32.pi * f32.i64 i * p / f32.i64 output_hz)

def note (i: i64) (duration: f32): []f32 =
  let p = pitch i
  let n = num_samples duration
  in tabulate n (sample p)

def break (duration: f32): []f32 =
  replicate (num_samples duration) 0.0

def play [n] (samples: [n]f32): [n]f32 =
  samples

def main = note 0 1 |> take 20 |> play

-- > :audio main
