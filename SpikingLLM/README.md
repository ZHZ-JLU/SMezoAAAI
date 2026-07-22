## SpikingLLM

# Install
```
conda env create -f environment.yml -n SpikingLLM
conda activate SpikingLLM
git clone git@github.com:Dao-AILab/fast-hadamard-transform.git
cd fast-hadamard-transform
pip install -e .
```

# Run
```
# Alignment
bash llama2_cal.sh SST2 0 125 6 0e-8 0e-4 5e-6
# Post-Alignment MeZO
bash llama2_cal_ft.sh SST2 0 125 6 2e-8 1e-4 5e-6
```
