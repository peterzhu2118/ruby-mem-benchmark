# Ruby Memory Benchmark

Used in the blog post [Adapting Ruby to the Era](TODO).

A benchmark that measures the memory of a Rails-like app after boot, and runs
unmodified on every Ruby from 1.8.7 to ruby-head.

## How it works

`bench/generate.rb` generates an app with 42 framework "gems", 90 models,
70 controllers, 511 routes and 331 locale files (Ruby and YAML) into
`bench/generated/`.

It is built on `bench/framework/minirails.rb`, which
implements the Rails idioms that shape a booted heap (concerns,
`class_attribute`, callbacks, validations, routes, I18n, autoloading...).

`bench/boot.rb` boots the app with eager loading, runs a few full GCs and
reports the process's memory. The app was tuned so that its heap matches a
fresh Rails 8.1 app on Ruby 3.4 (similar counts of classes, methods,
instruction sequences and strings).

## Running

```sh
build/build-all.sh      # build every Ruby into rubies/ (~15 min)
ruby bench/run.rb 10    # run each Ruby 10 times (~4 min)
```

Results go to `results/`. `ruby bench/generate.rb` regenerates the app if you
change the generator.

## Results

RSS after boot on Linux x86_64 with glibc malloc. ruby-head is `4f9356cb01` (2026-12-06).

| Ruby | RSS after boot (MB) |
|---|---:|
| 1.8.7-p374 | 96.9 ± 0.05 |
| 1.9.3-p551 | 116.2 ± 0.04 |
| 2.0.0-p648 | 126.9 ± 0.23 |
| 2.1.10 | 141.5 ± 0.05 |
| 2.2.10 | 118.8 ± 0.13 |
| 2.3.8 | 114.9 ± 0.04 |
| 2.4.10 | 98.4 ± 0.44 |
| 2.5.9 | 99.1 ± 0.30 |
| 2.6.10 | 98.1 ± 0.05 |
| 2.7.8 | 99.5 ± 0.06 |
| 3.0.7 | 96.8 ± 0.06 |
| 3.1.7 | 100.7 ± 0.18 |
| 3.2.11 | 101.0 ± 0.17 |
| 3.3.14 | 97.4 ± 0.21 |
| 3.4.13 | 90.8 ± 0.07 |
| 4.0.10 | 91.7 ± 0.35 |
| head | 75.0 ± 0.32 |
