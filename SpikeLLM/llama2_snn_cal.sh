export HF_ENDPOINT=https://hf-mirror.com

METHOD=zo 
TASK=$1         
STEPS=20000
IR=1e-7
gpu_id=$2
logging_steps=125
CAL_IR=$3

CUDA_VISIBLE_DEVICES=$gpu_id python chents_main_cal2.py \
--model meta-llama/Llama-2-7b-hf  \
--epochs 0 --q_output_dir ./results_7b/log_snn_llama2-7b_4bit_cal_$CAL_IR/$METHOD-$TASK-$STEPS-$IR \
--wbits 16 --abits 4 --lwc --let \
--let_lr 1e-3 --alpha 0.75 --seed 42 --addbit 2 --low_p 0.95 \
--train_as_classification True \
--task_name $TASK \
--trainer $METHOD \
--max_steps $STEPS \
--learning_rate $IR \
--logging_steps $logging_steps \
--output_dir ./results_7b/log_snn_llama2-7b_4bit_cal_$CAL_IR/$METHOD-$TASK-$STEPS-$IR \
--attn_implementation eager \
--resume ./results_7b/log_snn_llama2-7b_4bit/omni_parameters.pth \
--cal_epochs 20 \
--cal_save_path ./results_7b/log_snn_llama2-7b_4bit_cal_$CAL_IR \
--cal_lr $CAL_IR