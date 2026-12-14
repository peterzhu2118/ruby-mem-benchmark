# Ruby Memory Benchmark

Used in the blog post [Adapting Ruby to the Era](TODO).

A benchmark that measures the memory of a Rails-like app after boot, and runs
unmodified on every Ruby from 1.8.7 to 4.1.0-preview2.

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

RSS after boot on Linux x86_64 with glibc malloc.

| Ruby | RSS after boot (MB) |
|---|---:|
| 1.8.7-p374 | 96.9 ± 0.02 |
| 1.9.3-p551 | 116.2 ± 0.03 |
| 2.0.0-p648 | 126.9 ± 0.91 |
| 2.1.10 | 141.5 ± 0.07 |
| 2.2.10 | 118.7 ± 0.11 |
| 2.3.8 | 115.0 ± 0.03 |
| 2.4.10 | 97.9 ± 1.00 |
| 2.5.9 | 99.2 ± 0.23 |
| 2.6.10 | 98.1 ± 0.04 |
| 2.7.8 | 99.5 ± 0.06 |
| 3.0.7 | 96.7 ± 0.06 |
| 3.1.7 | 100.7 ± 0.07 |
| 3.2.11 | 100.9 ± 0.15 |
| 3.3.14 | 97.2 ± 0.19 |
| 3.4.13 | 90.8 ± 0.31 |
| 4.0.10 | 91.7 ± 0.14 |
| 4.1.0-preview2 | 75.7 ± 0.42 |

## railsbench

For comparison with a real Rails app, `bench/railsbench.rb` runs
[railsbench](https://github.com/ruby/ruby-bench/tree/main/benchmarks/railsbench)
from ruby-bench (`43d41e2`): a small SQLite-backed Rails 8.1 app that serves
HTML and JSON routes, 2,000 requests per iteration. Rails 8.1 needs Ruby 3.2
or later, so only those versions run.

```sh
ruby bench/railsbench.rb 5    # run each Ruby 5 times (~15 min)
```

Peak RSS (`VmHWM`) of the process, median ± standard deviation of 5 runs.

| Ruby | Peak RSS (MB) |
|---|---:|
| 3.2.11 | 119.2 ± 0.51 |
| 3.3.14 | 115.7 ± 0.85 |
| 3.4.13 | 104.4 ± 0.27 |
| 4.0.10 | 114.4 ± 0.82 |
| 4.1.0-preview2 | 96.0 ± 0.76 |
