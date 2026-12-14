Memory by object type after railsbench (GC slots + malloc, MB).

| Type | before | after | after − before |
|---|---:|---:|---:|
| IMEMO:iseq | 35.2 | 35.0 | -0.2 |
| DATA | 8.1 | 7.9 | -0.1 |
| STRING | 5.1 | 5.1 | -0.0 |
| ARRAY | 4.1 | 4.1 | +0.0 |
| CLASS | 2.7 | 2.6 | -0.2 |
| IMEMO:ment | 2.1 | 2.1 | +0.0 |
| REGEXP | 1.6 | 1.6 | +0.0 |
| IMEMO:callcache | 1.0 | 1.0 | +0.0 |
| HASH | 0.8 | 0.8 | +0.0 |
| MODULE | 0.6 | 0.6 | -0.1 |
| ICLASS | 0.4 | 0.4 | -0.0 |
| IMEMO:cref | 0.4 | 0.4 | +0.0 |
| IMEMO:env | 0.3 | 0.3 | +0.0 |
| OBJECT | 0.3 | 0.3 | +0.0 |
| SYMBOL | 0.1 | 0.1 | +0.0 |
| IMEMO:constcache | 0.1 | 0.1 | +0.0 |
| other types | 0.4 | 0.4 | +0.0 |
| **all objects** | **63.3** | **62.7** | **-0.6** |

Where the RSS is (MB). GC heap = allocated pages x 64 KiB; empty GC slots is the part
of it not holding a live object. malloc = the rest of the anonymous memory.

| | before | after | after − before |
|---|---:|---:|---:|
| live objects (slots + malloc) | 63.3 | 62.7 | -0.6 |
| empty GC slots | 14.7 | 14.9 | +0.2 |
| GC heap total | 29.3 | 29.6 | +0.3 |
| malloc heap ([heap] mapping) | 67.2 | 66.7 | -0.5 |
| files (binary, libraries) | 20.1 | 20.0 | -0.1 |
| RSS | 117.2 | 116.9 | -0.3 |

DATA objects by struct (memsize, MB), top entries.

| struct | before | after |
|---|---:|---:|
| VM/concurrent_set | 3.0 | 3.0 |
| VM/cc_table | 2.2 | 2.1 |
| VM/thread | 1.0 | 1.0 |
| symbol_id_entry_list | 0.5 | 0.5 |
| VM | 0.4 | 0.4 |
| proc | 0.4 | 0.4 |
| set | 0.2 | 0.2 |
| VM/shape_tree | 0.1 | 0.1 |
| fiber | 0.0 | 0.0 |
| VM/managed_id_table | 0.0 | 0.0 |
