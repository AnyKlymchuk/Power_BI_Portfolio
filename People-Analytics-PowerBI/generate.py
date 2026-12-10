import pandas as pd, numpy as np
from pathlib import Path
p=Path(__file__).parent; d=p/'data'; d.mkdir(exist_ok=True)
r=np.random.default_rng(42)
def save(n,rows): pd.DataFrame(rows).to_csv(d/(n+'.csv'),index=False)
dates=pd.date_range('2024-01-01','2026-09-30'); months=pd.date_range('2024-01-31','2026-09-30',freq='ME')
save('dim_date',pd.DataFrame({'date':dates,'year':dates.year,'month':dates.month,'month_end':dates+pd.offsets.MonthEnd(0)}))
save('dim_location',[{'location_id':i,'site':f'Site {i:02}','site_type':'Store' if i<=8 else ['Distribution','Contact centre','Head office'][i-9]} for i in range(1,12)])
save('dim_grade',[{'grade_id':i,'grade':f'G{i}'} for i in range(1,5)])
save('dim_job',[{'job_id':i,'job_family':v} for i,v in enumerate(['Retail','Operations','Customer service','Corporate'],1)])
e=[]; h=[]; a=[]; q=[]; s=[]; active={}; eid=0
for m in months:
 for loc in range(1,12):
  ids=[k for k,v in active.items() if v['location_id']==loc]; target=65 if loc<=8 else 110
  for _ in range(max(0,target-len(ids))):
   eid+=1; start=m.replace(day=1); grade=int(r.choice([1,2,3,4],p=[.55,.25,.15,.05])); gender=str(r.choice(['Female','Male'])); source=str(r.choice(['Referral','Agency','Direct','Job board'])); v=dict(employee_id=eid,hire_date=start,leave_date=None,leave_type=None,leave_reason=None,gender=gender,age_band=str(r.choice(['18–24','25–34','35–44','45–54','55+'])),recruitment_source=source,location_id=loc,grade_id=grade,job_id=1 if loc<=8 else loc-7,shift=str(r.choice(['Day','Evening','Night'])),manager_employee_id=None); e.append(v); active[eid]=v
   days=int(r.integers(10,60)); q.append(dict(requisition_id=len(q)+1,location_id=loc,job_id=v['job_id'],opened_date=start-pd.Timedelta(days=days),filled_date=start,recruitment_source=source,offers=1+int(r.random()<.25),accepted_offers=1))
  for k,v in list(active.items()):
   if v['location_id']!=loc: continue
   rate=.034 if loc<=8 and m<pd.Timestamp('2025-04-01') else .020 if loc<=8 else .022
   if r.random()<rate:
    v['leave_date']=m-pd.Timedelta(days=1); v['leave_type']=str(r.choice(['Voluntary','Involuntary'],p=[.85,.15])); v['leave_reason']=str(r.choice(['Pay','Rota','Career','Personal','Other'])); del active[k]; continue
   pay=12.5+v['grade_id']*3+(m.year-2024)*.7+(1 if loc<=8 and m>=pd.Timestamp('2025-04-01') else 0)+(0.4 if v['gender']=='Male' else 0)
   hours=int(r.choice([16,24,40])); available=hours/8*4.33
   h.append(dict(employee_id=k,snapshot_date=m,location_id=loc,grade_id=v['grade_id'],job_id=v['job_id'],shift=v['shift'],hourly_pay=round(pay,2),contract_hours=hours,available_days=round(available,2)))
   if r.random()<.08:
    days=int(r.integers(1,5)); a.append(dict(absence_id=len(a)+1,employee_id=k,location_id=loc,shift=v['shift'],absence_date=m.replace(day=5),days_lost=days))
  if m.month in [3,9]:
   for _ in range(35): s.append(dict(response_id=len(s)+1,survey_date=m,location_id=loc,enps_score=int(np.clip(round(r.normal(7 if loc<=8 and m>=pd.Timestamp('2025-04-01') else 6,2)),0,10))))
save('dim_employee',e); save('fact_headcount_monthly',h); save('fact_recruitment',q); save('fact_absence',a); save('fact_engagement_survey',s)
print({f.stem:len(pd.read_csv(f)) for f in d.glob('*.csv')})
