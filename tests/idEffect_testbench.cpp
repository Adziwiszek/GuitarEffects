#include <cmath>
#include <cstdio>
#include <cstdint>
#include <vector>
#include <stdio.h>

#include "VidEffect.h"
#include "verilated.h"
#include "verilated_vcd_c.h"

static VerilatedVcdC *trace;
static VidEffect *dut;

#define MHz 113.44
static uint64_t timestamp = 0;

void tick() {
  dut->CLK = 1;
  dut->eval();
  dut->CLK = 0;
  dut->eval();
  trace->dump(timestamp);
  timestamp += 10;
}

#define SAMPLERATE 44100.0
#define SIGNAL_HZ 200.0
#define SAMPLES 44100 * 3

// Return a sample from a sine wave
double sample(double s) {
  return sin(2.0 * s * M_PI * SIGNAL_HZ / SAMPLERATE);
}

/**
 * Write data to .wav file.
 *
 * https://pl.wikipedia.org/wiki/WAV
 * */
void write_wav(const char *path, const std::vector<int16_t> &pcm,
    uint32_t rate) {
  FILE *f = fopen(path, "wb");
  uint32_t data_bytes = pcm.size() * 2;
  uint32_t riff_size = 36 + data_bytes;
  uint32_t fmt_size = 16;
  uint32_t byte_rate = rate * 2;
  uint16_t fmt = 1, ch = 1, align = 2, bits = 16;

  fwrite("RIFF", 1, 4, f);
  fwrite(&riff_size, 4, 1, f);
  fwrite("WAVE", 1, 4, f);
  fwrite("fmt ", 1, 4, f); 
  fwrite(&fmt_size, 4, 1, f);
  fwrite(&fmt, 2, 1, f);
  fwrite(&ch, 2, 1, f);
  fwrite(&rate, 4, 1, f);
  fwrite(&byte_rate, 4, 1, f);
  fwrite(&align, 2, 1, f);
  fwrite(&bits, 2, 1, f);
  fwrite("data", 1, 4, f);
  fwrite(&data_bytes, 4, 1, f);
  fwrite(pcm.data(), 2, pcm.size(), f);
  fclose(f);
}

int main(int argc, char *argv[]) {
  Verilated::commandArgs(argc, argv);

  dut = new VidEffect;
  Verilated::traceEverOn(true);
  trace = new VerilatedVcdC;
  dut->trace(trace, 99);
  trace->open("wave.vcd");

  dut->CLK = 0;
  dut->RST = 1;
  dut->DATAIN = 0;
  for (int i = 0; i < 5; i++)
    tick();
  dut->RST = 0;

  std::vector<int16_t> pcm;
  pcm.reserve(SAMPLES);

  int samp, out;
  for (int i = 0; i < SAMPLES; i++) {
    samp = 1024 * sample(i);
    dut->DATAIN = samp;
    tick();
    out = dut->DATAOUT;
    //printf("%d %d\n", (out >> 8) & 255, out & 255);
    printf("%d\n", out);

    pcm.push_back((int16_t)((out - 1024) * 16));
  }

  // cleanup ticks
  for(int i = 0; i < 10; i++) tick();
  trace->close();
  delete trace;
  dut->final();
  delete dut;

  write_wav("out.wav", pcm, (uint32_t) SAMPLERATE);

  return 0;
}
