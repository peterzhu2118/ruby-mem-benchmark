Memory by object type after railsbench (GC slots + malloc, MB).

| Type | before | after | after − before |
|---|---:|---:|---:|
| IMEMO:iseq | 28.5 | 28.5 | +0.0 |
| DATA | 7.4 | 7.4 | +0.0 |
| STRING | 5.0 | 5.1 | +0.0 |
| IMEMO:ment | 4.2 | 4.2 | +0.0 |
| ARRAY | 3.8 | 3.8 | +0.0 |
| CLASS | 2.3 | 2.3 | +0.0 |
| REGEXP | 1.6 | 1.6 | +0.0 |
| IMEMO:callcache | 0.8 | 0.7 | -0.1 |
| HASH | 0.8 | 0.8 | +0.0 |
| MODULE | 0.5 | 0.5 | +0.0 |
| IMEMO:cref | 0.4 | 0.4 | +0.0 |
| ICLASS | 0.4 | 0.4 | +0.0 |
| IMEMO:env | 0.3 | 0.3 | +0.0 |
| OBJECT | 0.3 | 0.3 | +0.0 |
| SYMBOL | 0.1 | 0.1 | +0.0 |
| IMEMO:constcache | 0.1 | 0.1 | +0.0 |
| other types | 0.4 | 0.4 | +0.0 |
| **all objects** | **57.0** | **56.8** | **-0.1** |

Where the RSS is (MB). GC heap = allocated pages x 64 KiB; empty GC slots is the part
of it not holding a live object. malloc = the rest of the anonymous memory.

| | before | after | after − before |
|---|---:|---:|---:|
| live objects (slots + malloc) | 57.0 | 56.8 | -0.1 |
| empty GC slots | 15.6 | 11.7 | -3.8 |
| GC heap total | 29.1 | 25.1 | -3.9 |
| malloc heap ([heap] mapping) | 59.2 | 57.2 | -2.1 |
| files (binary, libraries) | 18.7 | 20.5 | +1.8 |
| RSS | 109.4 | 105.1 | -4.2 |

DATA objects by struct (memsize, MB), top entries.

| struct | before | after |
|---|---:|---:|
| VM/concurrent_set | 3.0 | 3.0 |
| VM/cc_table | 1.6 | 1.6 |
| VM/thread | 1.0 | 1.0 |
| symbol_id_entry_list | 0.5 | 0.5 |
| VM | 0.4 | 0.4 |
| proc | 0.4 | 0.4 |
| set | 0.2 | 0.2 |
| VM/shape_tree | 0.1 | 0.1 |
| fiber | 0.0 | 0.0 |
| autoload_const | 0.0 | 0.0 |
