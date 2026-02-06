project new -name Catapult_CNN -dir ./Catapult_CNN
solution new solution
solution options defaults
options set Project/ProjectNamePrefix Catapult_CNN
solution options set /Input/TargetPlatform x86_64
solution options set /Input/SearchPath {/usr/include/x86_64-linux-gnu /tp/xph3sei/xph3sei702/3a-cnn-zybo/include}
solution options set /Input/LibPaths {/usr/lib /usr/lib/x86_64-linux-gnu}
solution options set /Output/GenerateCycleNetlist false
solution options set /TextEditor/FontSize 9
solution options set /Flows/Precision/addio false
flow package option set /QuestaSIM/SCCOM_OPTS {-O2 -g0 -x c++ -Wall -Wno-unused-label -Wno-unknown-pragmas}
flow package require /SCVerify
solution file add ../include/coeffs_double.h -type CHEADER -exclude true
solution file add ../include/preprocess_image.h -type CHEADER -exclude true
solution file add ../include/coeffs_fixed.h -type CHEADER
solution file add ../include/config.h -type CHEADER
solution file add ../include/cnn_ref.h -type CHEADER -exclude true
solution file add ../include/cnn_fixed_opt.h -type CHEADER
solution file add ../src/preprocess_image.cpp -type C++ -exclude true
solution file add ../src/cnn_fixed_opt.cpp -type C++
solution file add ../src/cnn_ref.cpp -type C++ -exclude true
solution file add ../src/cnn_scverify_bench.cpp -type C++ -exclude true
go analyze
solution design set cnn_hardware_opt -top
go compile
solution library add mgc_Xilinx-ZYNQ-2_beh -- -rtlsyntool Precision -manufacturer Xilinx -family ZYNQ -speed -2 -part xc7z020clg400-2
solution library add Xilinx_RAMS
go libraries
directive set -CLOCKS {clk {-CLOCK_PERIOD 20 -CLOCK_EDGE rising -CLOCK_HIGH_TIME 10 -CLOCK_OFFSET 0.000000 -CLOCK_UNCERTAINTY 0.0 -RESET_KIND sync -RESET_SYNC_NAME rst -RESET_SYNC_ACTIVE high -RESET_ASYNC_NAME arst_n -RESET_ASYNC_ACTIVE low -ENABLE_NAME {} -ENABLE_ACTIVE high}}
directive set /cnn_hardware_opt -START_FLAG start
directive set /cnn_hardware_opt -READY_FLAG ready
directive set /cnn_hardware_opt -DONE_FLAG done
go assembly
directive set /cnn_hardware_opt/image_in:rsc -MAP_TO_MODULE {Xilinx_RAMS.BLOCK_1R1W_RBW_DUAL suppress_sim_read_addr_range_errs=1}
directive set /cnn_hardware_opt/prob_out:rsc -MAP_TO_MODULE {Xilinx_RAMS.BLOCK_1R1W_RBW_DUAL suppress_sim_read_addr_range_errs=1}
directive set /cnn_hardware_opt/prob_out -WORD_WIDTH 10
go architect
go allocate
go extract
