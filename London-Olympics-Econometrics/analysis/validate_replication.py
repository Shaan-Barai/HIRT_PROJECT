"""Independent dummy-variable OLS check of the recovered analysis panel."""
from pathlib import Path
import numpy as np
import pandas as pd
import statsmodels.formula.api as smf
ROOT = Path(__file__).resolve().parents[1]
panel = pd.read_csv(ROOT/'data/hirt_recovered_panel.csv')
ids = pd.read_csv(ROOT/'data/hirt_sampled_lsoas.csv')
assert not panel.duplicated(['LSOA','Year']).any()
assert panel.groupby('Exposure').LSOA.nunique().to_dict() == {'high':60,'medium':60,'low':60}
assert panel.groupby('LSOA').Year.nunique().eq(13).all()
assert set(panel.Year)==set(range(2000,2013))
assert set(map(tuple,panel[['LSOA','Exposure']].drop_duplicates().to_numpy())) == set(map(tuple,ids[['LSOA','Exposure']].to_numpy()))
rows=[]
for treated,control,target,n_target,se_target in [('high','low',.092,1502,.017),('high','medium',.061,1493,.020),('medium','low',.031,1525,.016)]:
    df=panel[panel.Exposure.isin([treated,control])].dropna(subset=['LnPrice']).copy()
    df['Treatment']=(df.Exposure==treated).astype(int)
    df['Post2005']=(df.Year>=2005).astype(int)
    model=smf.ols('LnPrice ~ Treatment:Post2005 + C(LSOA) + C(Year)',df).fit(cov_type='cluster',cov_kwds={'groups':df.LSOA})
    b=model.params['Treatment:Post2005']; se=model.bse['Treatment:Post2005']
    rows.append(dict(contrast=f'{treated}_{control}',estimate=b,cluster_se_statsmodels=se,p_value=model.pvalues['Treatment:Post2005'],observations=int(model.nobs),paper_estimate=target,paper_se=se_target,paper_observations=n_target,coefficient_match=round(b,3)==target,count_match=int(model.nobs)==n_target))
results=pd.DataFrame(rows)
results.to_csv(ROOT/'results/did_python_validation.csv',index=False)
print(results.to_string(index=False))
assert results.coefficient_match.all() and results.count_match.all()
