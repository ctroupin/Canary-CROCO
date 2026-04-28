ValueError: The dataset doesn't define a longitude axis
→ https://forum.croco-ocean.org/t/feedback-on-make-bry-croco-pytools/7469


Compile croco tools

Error: Rank mismatch between actual argument at (1) and actual argument at (2) (scalar and rank-1)



FileNotFoundError: [Errno 2] No such file or directory: 'meson'
→ need to activate the environment

(croco_pyenv) ctroupin@ctroupin-laptop prepro $ python make_ini.py ibc_nea_therese.ini
Traceback (most recent call last):
  File "/media/ctroupin/T7Shield/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/make_ini.py", line 29, in <module>
    from Modules.croco_class import CROCO
  File "/media/ctroupin/T7Shield/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/Modules/croco_class.py", line 2, in <module>
    from Modules.widget import create_edit_widget, map_editor_widget, rivers_editor_widget
  File "/media/ctroupin/T7Shield/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/Modules/widget.py", line 8, in <module>
    import netCDF4
  File "/home/ctroupin/.local/lib/python3.11/site-packages/netCDF4/__init__.py", line 3, in <module>
    from ._netCDF4 import *
  File "src/netCDF4/_netCDF4.pyx", line 1, in init netCDF4._netCDF4
ValueError: numpy.dtype size changed, may indicate binary incompatibility. Expected 96 from C header, got 88 from PyObject


→ 


Traceback (most recent call last):
  File "/media/ctroupin/T7Shield/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/make_ini.py", line 29, in <module>
    from Modules.croco_class import CROCO
  File "/media/ctroupin/T7Shield/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/Modules/croco_class.py", line 2, in <module>
    from Modules.widget import create_edit_widget, map_editor_widget, rivers_editor_widget
  File "/media/ctroupin/T7Shield/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/Modules/widget.py", line 21, in <module>
    from Modules.rivers_tools import (
  File "/media/ctroupin/T7Shield/Projects/CROCO-Canary/croco_pytools-v2.0.3/prepro/Modules/rivers_tools.py", line 9, in <module>
    import xarray as xr
  File "/home/ctroupin/.local/share/mamba/envs/croco_pyenv/lib/python3.11/site-packages/xarray/__init__.py", line 3, in <module>
    from xarray import coders, groupers, indexes, testing, tutorial, ufuncs
  File "/home/ctroupin/.local/share/mamba/envs/croco_pyenv/lib/python3.11/site-packages/xarray/coders.py", line 6, in <module>
    from xarray.coding.times import CFDatetimeCoder, CFTimedeltaCoder
  File "/home/ctroupin/.local/share/mamba/envs/croco_pyenv/lib/python3.11/site-packages/xarray/coding/times.py", line 15, in <module>
    from xarray.coding.common import (
  File "/home/ctroupin/.local/share/mamba/envs/croco_pyenv/lib/python3.11/site-packages/xarray/coding/common.py", line 8, in <module>
    from xarray.core import indexing
  File "/home/ctroupin/.local/share/mamba/envs/croco_pyenv/lib/python3.11/site-packages/xarray/core/indexing.py", line 20, in <module>
    from xarray.core import duck_array_ops
  File "/home/ctroupin/.local/share/mamba/envs/croco_pyenv/lib/python3.11/site-packages/xarray/core/duck_array_ops.py", line 27, in <module>
    from xarray.compat import dask_array_compat, dask_array_ops
  File "/home/ctroupin/.local/share/mamba/envs/croco_pyenv/lib/python3.11/site-packages/xarray/compat/dask_array_ops.py", line 6, in <module>
    from xarray.core import dtypes, nputils
  File "/home/ctroupin/.local/share/mamba/envs/croco_pyenv/lib/python3.11/site-packages/xarray/core/nputils.py", line 16, in <module>
    from numpy.lib.array_utils import (  # type: ignore[import-not-found,unused-ignore]
ModuleNotFoundError: No module named 'numpy.lib.array_utils'

ModuleNotFoundError: No module named 'numpy.lib.array_utils'


readfortrancode: could not find include file 'netcdf.inc' in . Ignoring.

