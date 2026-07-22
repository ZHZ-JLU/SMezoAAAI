## SpikeLLM

# Install
```
conda env create -f environment.yml -n SpikeLLM
conda activate SpikeLLM
```

# Run
```
# Alignment
bash llama2_cal.sh SST2 0 125 6 0e-7 0e-3 5e-6
# Post-Alignment MeZO
bash llama2_cal_ft.sh SST2 0 125 6 1e-7 1e-3 5e-6
```
