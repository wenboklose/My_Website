# My_Website

This website is built with Quarto. On Linux, install Quarto and R with the
`knitr` and `rmarkdown` packages, then set up Python 3.12 for the executable
Python code blocks:

```bash
python3.12 -m venv ~/venv-gpu
source ~/venv-gpu/bin/activate
python -m pip install -r requirements.txt
python -m ipykernel install --user --name python3 \
  --display-name "Python 3.12 (Website)"
quarto render
```

PyTorch with CUDA is optional and should be installed separately using the
appropriate PyTorch index for the machine's CUDA setup.
