(async()=>{
const cards=Array.from(document.querySelectorAll('.hl_funnels--website-pages [id="website-card"]'));
if(!cards.length){alert('Open the GHL website Pages list first.');return;}
if(document.getElementById('nzil-scan'))return;
const ids={"Home": "STA-001", "Information Page": "STA-006", "Visa Page": "STA-004", "Employer Services": "STA-005", "About Us": "STA-007", "Aaron Martin": "TEAM-001", "Ganesh Kambli": "TEAM-002", "Simona Buono": "TEAM-003", "Elsa Bi": "TEAM-004", "Gayatri Kansara": "TEAM-005", "Sanchi Atwal": "TEAM-006", "Darryl Montgomery": "TEAM-007", "Trina Offenbaker": "TEAM-008", "Employer Accreditation Webinar": "WEB-003", "Accredited Employer Work Visa Webinar": "WEB-001", "Active Investor Plus Visa Webinar": "WEB-002", "Partnership Visa Webinar": "WEB-005", "Student Visa Webinar": "WEB-006", "Job Check Webinar": "WEB-004", "Accreditation Guidance": "EMP-001", "Job Check and Labour Market Testing Support": "EMP-002", "Work Visa Expertise": "EMP-004", "Contact Us": "STA-003", "Introductory Call": "STA-002", "Terms of Engagement": "STA-011", "Parker | Marmont": "PTR-006", "Helm Wealth Advisory": "PTR-004", "Spratt Financial Services": "PTR-007", "Davenports Law": "PTR-003", "Crockers Property Management": "PTR-002", "Baucher Consulting Limited": "PTR-001", "William Buck": "PTR-008", "Mark Donovan Barrister": "PTR-005", "Post Study Work Visa": "VIS-003", "Accredited Employer Work Visa": "VIS-001", "Specific Purpose Work Visa": "VIS-002", "Straight to Residence Work Visa": "VIS-004", "Skilled Migrant Resident Visa": "VIS-005", "Partner of a Worker Visa": "VIS-006", "Partner of a Student Visa": "VIS-007", "Partner of a New Zealander Visa": "VIS-008", "Parent and Dependent Child Visas": "VIS-009", "Active Investor Plus Visa": "VIS-010", "Business Investor Visa": "VIS-011", "Entrepreneur Visa": "VIS-012", "Global Impact Visa": "VIS-013", "International Fee Paying Student Visa": "VIS-014", "Domestic Student Visas": "VIS-015", "General Visitor Visa": "VIS-016", "Reconsideration Requests": "VIS-017", "Residence Appeals": "VIS-018", "Deportation Appeals": "VIS-019", "Section 61 Requests": "VIS-020", "Requests for Ministerial Intervention": "VIS-021", "A Smooth And Stress Free Immigration Journey": "INF-001", "A Trusted Partner Through A Complex Immigration Journey": "INF-002", "An Architect Building His Future Here": "INF-003", "Bancorp Group": "INF-004", "Character Waiver Success": "INF-005", "Chris's Accredited Employer Work Visa Success Story": "INF-006", "Coversure Insurance For Migrants": "INF-007", "Coversure Parent Boost Visa Insurance": "INF-008", "Forsyth Barr": "INF-009", "From Uncertainty To Permanent Residence": "INF-010", "Helping businesses become accredited": "INF-011", "How to Migrate to NZ": "INF-012", "How to Respond to a PPI Letter": "INF-013", "India New Zealand Free Trade Agreement New Work Visa Opportunities": "INF-014", "JBWere & Nexus Capital": "INF-015", "Journey to Feeling at Home in NZ": "INF-016", "Mother’s New Zealand Visa Success Story": "INF-017", "Motion Capital": "INF-018", "Overcoming Partnership Visa Confusion": "INF-019", "Private Capital Group Podcast": "INF-020", "Proof of Relationship Guide": "INF-021", "Reuniting Family": "INF-022", "Roger Dickie New Zealand": "INF-023", "Shamit's Immigration Success Story: Finding Clarity During a Challenging Time": "INF-024", "Skilled Migrant Category Changes 2026": "INF-025", "Beyond Borders: A Visa Success Story": "INF-026", "Help When Partnerships End": "INF-027", "Assistance With Difficult Circumstances": "INF-028", "Helping a Single Dad Defy the Odds": "INF-029", "Guiding A Student To Residency": "INF-030", "Proving Partnership": "INF-031", "Consultation - Confirmation": "STA-009"},rows=[["Page ID", "GHL page name", "GHL preview URL", "Thumbnail URL"]],sleep=ms=>new Promise(r=>setTimeout(r,ms));
const progress=document.createElement('button');
progress.id='nzil-scan';
progress.style.cssText='position:fixed;z-index:2147483647;right:20px;bottom:20px;padding:16px;border-radius:12px;background:#102b3a;color:white;cursor:pointer';
let cancel=false;
progress.onclick=()=>cancel=true;
document.body.append(progress);
const offsets=[];
for(let el=cards[0].parentElement;el;el=el.parentElement)if(el.scrollHeight>el.clientHeight)offsets.push([el,el.scrollTop]);
const image=card=>card.querySelector('img[src*="/snapshots/"]')?.src||'';
const name=card=>card.querySelector('h6')?.textContent.trim()||'';
const snap=src=>src.match(/\/snapshots\/([a-zA-Z0-9_-]+)\./)?.[1]||'';
const names=cards.map(name),seen=new Map();
function collect(){
 cards.forEach(card=>{const src=image(card);if(src)seen.set(card,src)});
}
try{
 collect();
 for(let i=0;i<cards.length&&!cancel;i++){
  const card=cards[i];
  if(seen.has(card))continue;
  progress.textContent='Scanning '+(i+1)+' of '+cards.length+' · Click to cancel';
  card.scrollIntoView({behavior:'instant',block:'center'});
  for(let tries=0;tries<15&&!image(card)&&!cancel;tries++)await sleep(100);
  collect();
 }
 if(cancel)return;
 cards.forEach((card,i)=>{
  const src=seen.get(card)||'',id=snap(src);
  rows.push([Object.hasOwn(ids,names[i])?ids[names[i]]:'',names[i],id?'https://visas.nzil.co.nz/preview/'+id+'?notrack=true':'',src]);
 });
}finally{
 offsets.forEach(([el,y])=>el.scrollTop=y);
 progress.remove();
}
const quote=v=>'"'+(/^\s*[=+\-@]/.test(v)?"'":'')+v.replaceAll('"','""')+'"';
const csv=rows.map(row=>row.map(quote).join(',')).join('\r\n');
const a=document.createElement('a');
a.href=URL.createObjectURL(new Blob(['\ufeff'+csv],{type:'text/csv;charset=utf-8'}));
a.download='NZIL-GHL-previews.csv';
a.click();
setTimeout(()=>URL.revokeObjectURL(a.href),30000);
alert(rows.slice(1).filter(row=>row[2]).length+' of '+cards.length+' preview links found. Check blank rows manually.');
})()