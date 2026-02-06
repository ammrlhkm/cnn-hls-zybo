project new -name Catapult_Conv -dir ./Catapult_Conv
solution new solution
solution options defaults
options set Project/ProjectNamePrefix Catapult_Conv
solution options set /Input/TargetPlatform x86_64
solution options set /Input/SearchPath {/usr/include/x86_64-linux-gnu /tp/xph3sei/xph3sei702/3a-cnn-zybo/include}
solution options set /Input/LibPaths {/usr/lib /usr/lib/x86_64-linux-gnu}
solution options set /Output/GenerateCycleNetlist false
solution options set /TextEditor/FontSize 9
solution options set /Flows/Precision/addio false
flow package option set /QuestaSIM/SCCOM_OPTS {-O2 -g0 -x c++ -Wall -Wno-unused-label -Wno-unknown-pragmas}
flow package require /SCVerify
solution file add ../include/preprocess_image.h -type CHEADER -exclude true
solution file add ../include/config.h -type CHEADER
solution file add ../include/conv_fixed.h -type CHEADER
solution file add ../src/preprocess_image.cpp -type C++ -exclude true
solution file add ../src/conv_fixed.cpp -type C++
solution file add ../src/conv_scverify_bench.cpp -type C++ -exclude true
go analyze
solution design set edge_detection -top
go compile
solution library add mgc_Xilinx-ZYNQ-2_beh -- -rtlsyntool Precision -manufacturer Xilinx -family ZYNQ -speed -2 -part xc7z020clg400-2
solution library add Xilinx_RAMS
go libraries
directive set -CLOCKS {clk {-CLOCK_PERIOD 20 -CLOCK_EDGE rising -CLOCK_HIGH_TIME 10 -CLOCK_OFFSET 0.000000 -CLOCK_UNCERTAINTY 0.0 -RESET_KIND sync -RESET_SYNC_NAME rst -RESET_SYNC_ACTIVE high -RESET_ASYNC_NAME arst_n -RESET_ASYNC_ACTIVE low -ENABLE_NAME {} -ENABLE_ACTIVE high}}
go assembly
go architect
go allocate
go extract
