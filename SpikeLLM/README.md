## SpikeLLM

# Install
```
conda env create -f environment.yml -n SpikeLLM
conda activate SpikeLLM
```

# Run
```
# Conversion
python generate_act_scale_shift.py
bash llama2_snn_42.sh SST2 0
# Alignment
bash llama2_snn_cal.sh.sh SST2 0 5e-6
# Post-Alignment MeZO
bash llama2_snn_cal_ft.sh SST2 0 125 20000 1e-7 5e-6
```
