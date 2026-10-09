#!/bin/bash
cargo +nightly ndk -t armeabi-v7a -o $HOME/AndroidStudioProjects/blazeftc/blazeftc/src/main/jniLibs build -Z build-std --release
RUSTFLAGS='-C target-cpu=cortex-a53' cargo +nightly ndk -t arm64-v8a -o $HOME/AndroidStudioProjects/blazeftc/blazeftc/src/main/jniLibs build -Z build-std --release
POS=${pwd}
cd $HOME/AndroidStudioProjects/blazeftc/blazeftc/src/main/jniLibs
mv ./arm64-v8a/libblaze_ftc_quickstart.so ./arm64-v8a/libblaze_ftc_neutrino.so
mv ./armeabi-v7a/libblaze_ftc_quickstart.so ./armeabi-v7a/libblaze_ftc_neutrino.so
cd $POS

#cargo +nightly bloat --release --crates
### File  .text     Size Crate
   #10.7%  39.8% 367.7KiB std
   # 7.1%  26.2% 242.1KiB blaze_ftc
   # 3.5%  13.1% 121.0KiB crossbeam_channel
   # 3.3%  12.4% 114.3KiB jni
   # 0.8%   3.2%  29.1KiB blaze_ftc_quickstart
   # 0.1%   0.5%   4.5KiB regex_automata
   # 0.1%   0.5%   4.4KiB android_logger
   # 0.1%   0.5%   4.3KiB simdutf8
   # 0.1%   0.5%   4.2KiB autocfg
   # 0.1%   0.4%   3.4KiB toml_edit
   # 0.1%   0.4%   3.4KiB proc_macro2
   # 0.1%   0.3%   3.2KiB thread_priority
   # 0.1%   0.3%   2.8KiB syn
   # 0.1%   0.2%   1.8KiB hashbrown
   # 0.0%   0.1%   1.1KiB serial2
   # 0.0%   0.1%     975B env_filter
   # 0.0%   0.1%     894B memchr
   # 0.0%   0.1%     870B simd_cesu8
   # 0.0%   0.1%     474B toml_parser
   # 0.0%   0.0%     470B spin_sleep
   # 0.0%   0.2%   1.6KiB And 9 more crates. Use -n N to show more.
   #26.9% 100.0% 923.6KiB .text section size, the file size is 3.3MiB

#cargo +nightly bloat -Z build-std --release --crates
### File  .text     Size Crate
   #15.7%  25.9% 242.2KiB blaze_ftc
   #11.2%  18.5% 173.3KiB core
   # 7.8%  12.9% 121.0KiB crossbeam_channel
   # 7.6%  12.6% 118.1KiB std
   # 7.4%  12.2% 114.2KiB jni
   # 2.5%   4.1%  38.4KiB gimli
   # 1.9%   3.1%  29.0KiB blaze_ftc_quickstart
   # 1.5%   2.5%  23.7KiB rustc_demangle
   # 0.8%   1.4%  12.9KiB addr2line
   # 0.8%   1.3%  12.6KiB miniz_oxide
   # 0.7%   1.2%  11.3KiB alloc
   # 0.3%   0.5%   4.6KiB regex_automata
   # 0.3%   0.5%   4.5KiB android_logger
   # 0.3%   0.5%   4.3KiB simdutf8
   # 0.2%   0.3%   3.2KiB thread_priority
   # 0.1%   0.2%   2.2KiB hashbrown
   # 0.1%   0.2%   1.7KiB std_detect
   # 0.1%   0.1%   1.1KiB serial2
   # 0.1%   0.1%     990B adler2
   # 0.1%   0.1%     975B env_filter
   # 0.2%   0.4%   3.8KiB And 10 more crates. Use -n N to show more.
   #60.5% 100.0% 935.1KiB .text section size, the file size is 1.5MiB