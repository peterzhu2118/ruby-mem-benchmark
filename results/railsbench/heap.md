Memory by object type after railsbench (GC slots + malloc, MB).

| Type | 4.0.10 | 4.1.0-preview2 | 4.1.0-preview2 − 4.0.10 |
|---|---:|---:|---:|
| IMEMO:iseq | 34.4 | 21.4 | -13.0 |
| DATA | 6.5 | 7.3 | +0.8 |
| STRING | 5.8 | 5.0 | -0.8 |
| ARRAY | 4.5 | 3.8 | -0.7 |
| IMEMO:ment | 2.1 | 4.2 | +2.2 |
| CLASS | 2.7 | 2.3 | -0.5 |
| HASH | 1.1 | 0.8 | -0.3 |
| REGEXP | 0.9 | 0.9 | +0.0 |
| IMEMO:callcache | 0.9 | 0.7 | -0.2 |
| MODULE | 0.6 | 0.5 | -0.1 |
| OBJECT | 0.4 | 0.3 | -0.1 |
| ICLASS | 0.4 | 0.4 | -0.0 |
| IMEMO:cref | 0.4 | 0.4 | +0.0 |
| IMEMO:env | 0.3 | 0.3 | -0.0 |
| IMEMO:constcache | 0.1 | 0.1 | -0.0 |
| SYMBOL | 0.1 | 0.1 | +0.0 |
| MATCH | 0.1 | 0.1 | -0.1 |
| other types | 0.2 | 0.3 | +0.2 |
| **all objects** | **61.6** | **48.9** | **-12.8** |

Where the RSS is (MB). GC heap = allocated pages x 64 KiB; empty GC slots is the part
of it not holding a live object. malloc = the rest of the anonymous memory.

| | 4.0.10 | 4.1.0-preview2 | 4.1.0-preview2 − 4.0.10 |
|---|---:|---:|---:|
| live objects (slots + malloc) | 61.6 | 48.9 | -12.8 |
| empty GC slots | 15.4 | 11.9 | -3.4 |
| GC heap total | 30.1 | 25.2 | -4.9 |
| malloc heap ([heap] mapping) | 64.9 | 48.6 | -16.2 |
| files (binary, libraries) | 18.9 | 20.5 | +1.6 |
| RSS | 116.2 | 96.6 | -19.6 |

DATA objects by struct (memsize, MB), top entries.

| struct | 4.0.10 | 4.1.0-preview2 |
|---|---:|---:|
| VM/concurrent_set | 3.0 | 3.0 |
| VM/cc_table | 2.1 | 1.6 |
| VM/thread | 0.0 | 1.0 |
| symbol_id_entry_list | 0.0 | 0.5 |
| VM | 0.4 | 0.3 |
| proc | 0.4 | 0.4 |
| set | 0.2 | 0.2 |
| VM/shape_tree | 0.1 | 0.1 |
| fiber | 0.1 | 0.0 |
| VM/const_path_tree | 0.0 | 0.0 |
