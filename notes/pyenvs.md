### Flash-attention

```bash
conda create -n env_name python=3.11 -y
conda activate env_name

# module load gcc-14.2.2
conda install nvidia/label/cuda-12.9.1::cuda-toolkit
pip install torch==2.6.0 torchvision torchaudio
pip install ninja packaging
MAX_JOBS=4 pip install flash-attn --no-build-isolation --no-cache-dir
```

### Mamba-ssm

```bash
conda create -n <env> python=3.11 -y
conda activate <env>

pip3 install torch==2.6.0
pip install mamba-ssm --no-build-isolation
```

### Evo2

```bash
# conda create --prefix /local/slurm-$SLURM_JOB_ID/local/env/schicfm python=3.11 -y
# conda activate /local/slurm-$SLURM_JOB_ID/local/env/schicfm
conda create -n <env> python=3.11 -y
conda activate <env>

# psc: module load cuda/12.4.0 cudnn/8.0.4 gcc/10.2.0
pip install torch==2.6.0 vtx==1.0.6 numpy==2.2.6 huggingface_hub biopython

# set huggingface hub cache dir via env var
# HF_HUB_CACHE=/local/slurm-${SLURM_JOB_ID}/local/hf_cache python
```

### Bionemo

```bash
# conda create --prefix /local/slurm-$SLURM_JOB_ID/local/env/schicfm python=3.11 -y
# conda activate /local/slurm-$SLURM_JOB_ID/local/env/schicfm
conda create -n <env> python=3.11 -y
conda activate <env>

# psc: module load cuda/12.6.1 cudnn/8.0.4
pip install torch==2.6.0 torchvision torchaudio

git clone git@github.com:NVIDIA/bionemo-framework.git
cd bionemo-framework/sub-packages/bionemo-evo2
pip install .

pip install nemo-toolkit==2.3.1 opencc==1.1.6  # XXX: mamba-ssm install failed
pip install --no-build-isolation transformer-engine[pytorch]==1.13.0
pip install git+https://github.com/NVIDIA/nvidia-resiliency-ext

# NEMO_HOME=/local/slurm-$SLURM_JOB_ID/local/cache/nemo evo2_convert_to_nemo2 --model-path hf://arcinstitute/savanna_evo2_7b_base --model-size 7b --output-dir outputs/nemo2_evo2_7b_8k/
```
