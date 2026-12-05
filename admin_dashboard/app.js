const data={
 'Harithakarmasena':[{name:'Moly',place:'Wayanad',phone:'9538761534',team:'Team 1',area:'PERIKALLOOR KADAV',role:'Team Lead'},{name:'Joly',place:'Wayanad',phone:'9768543124',team:'Team 1',area:'PERIKALLOOR KADAV',role:'Member'},{name:'Mary',place:'Wayanad',phone:'7594086883',team:'Team 2',area:'Boothanam kunnu',role:'Team Lead'}],
 'Workers':[{team:'Team 1',phone:'9567421568',area:'PERIKALLOOR KADAV'},{team:'Team 2',phone:'9436872546',area:'Boothanam kunnu'}],
 'Panchayat':[{name:'Mullankolly',place:'Wayanad',phone:'0493624XXXX'}],
 'Ward Details':[{ward:'1',panchayat:'Mullankolly',phone:'9034324455'},{ward:'2',panchayat:'Mullankolly',phone:'9448754934'}],
 'Area':[{area:'PERIKALLOOR KADAV',ward:'Ward 1'},{area:'Boothanam kunnu',ward:'Ward 2'}],
 'Timetable':[{month:'March',waste:'Cloth waste (textiles)',date:'2026-03-20',area:'PERIKALLOOR KADAV'},{month:'March',waste:'Plastic',date:'2026-03-22',area:'Boothanam kunnu'}],
 'User Requests':[{name:'Anamika',place:'Perikalloor kadav',phone:'9845232545',description:'Need to pick the cloth waste',waste:'Cloth waste (textiles)',status:'Assigned'},{name:'Sini',place:'Perikalloor kadav',phone:'9468519762',description:'Please collect the cloth waste also',waste:'Cloth',status:'Pending'}],
 'Payments':[{team:'Team 1',name:'Sini',amount:'₹60',status:'Pending'},{team:'Team 1',name:'Sini',amount:'₹100',status:'Pending'}],
 'Attendance':[{team:'Team 1',name:'Joly',date:'March 11, 2026',attendance:'Absent'},{team:'Team 1',name:'Moly',date:'March 11, 2026',attendance:'Present'},{team:'Team 2',name:'Mary',date:'March 17, 2026',attendance:'Absent'}],
 'Complaints':[{name:'Resident',complaint:'Waste not collected',reply:'We will reach you soon',status:'Open'},{name:'Resident',complaint:'Not satisfied with worker behaviour',reply:'We will take necessary action after enquiry',status:'Replied'}]
};
const columns={'Harithakarmasena':['name','place','phone','team','area','role'],'Workers':['worker_code','name','team','phone','area'],'Panchayat':['name','place','phone'],'Ward Details':['ward','panchayat','phone'],'Area':['area','ward'],'Timetable':['month','waste','date','area'],'User Requests':['name','place','phone','description','waste','status'],'Payments':['team','name','amount','status'],'Attendance':['team','name','date','attendance'],'Complaints':['name','complaint','reply','status']};
const labels={name:'Member / Resident Name',place:'Place',phone:'Phone Number',worker_code:'Worker Code',team:'Team Name',area:'Area',role:'Role',ward:'Ward Number',panchayat:'Panchayat Name',month:'Month',waste:'Type of Waste',date:'Date',description:'Description',status:'Status',amount:'Amount',attendance:'Attendance',complaint:'Complaint',reply:'Reply'};
let current='Dashboard';const content=document.getElementById('content');
function titleCase(s){return s.charAt(0).toUpperCase()+s.slice(1)}
function render(){document.querySelectorAll('.nav-item').forEach(b=>b.classList.toggle('active',b.dataset.page===current));if(current==='Dashboard'){content.innerHTML=`<h2 class="page-title">Dashboard Overview</h2><div class="stats"><div class="stat"><span class="label">HKS Members</span><strong>${data.Harithakarmasena.length}</strong></div><div class="stat"><span class="label">Workers / Teams</span><strong>${data.Workers.length}</strong></div><div class="stat"><span class="label">Pending Requests</span><strong>${data['User Requests'].filter(x=>x.status==='Pending').length}</strong></div><div class="stat"><span class="label">Payment Records</span><strong>${data.Payments.length}</strong></div></div><div class="panel"><h3>Collection management</h3><p>Use the navigation menu to manage members, workers, areas, collection schedules, requests, payments, attendance and complaints.</p><button class="btn" onclick="go('User Requests')">View user requests</button></div><div class="panel"><h3>Recent requests</h3>${table('User Requests',true)}</div>`;return}
if (current === 'Messages') {
  content.innerHTML = `
    <h2 class="page-title">Worker–Resident Messages</h2>
    <div class="panel">
      <h3>Send a message</h3>
      <label>Recipient User ID</label>
      <input id="messageReceiver" class="search"
        placeholder="Enter recipient UUID">
      <label>Message</label>
      <textarea id="messageText" class="search"
        placeholder="Type your message..."></textarea>
      <button class="btn" onclick="sendMessage()">
        Send Message
      </button>
    </div>
    <div class="panel">
      <h3>Messages</h3>
      <div id="messageList">Loading messages...</div>
    </div>
  `;
  loadMessages();
  return;
}

content.innerHTML=`<h2 class="page-title">${current}</h2><div class="panel"><div class="toolbar"><input class="search" id="search" placeholder="Search ${current.toLowerCase()}..." oninput="filterRows()"><button class="btn" onclick="openForm()">＋ Add New</button></div><div id="tableWrap">${table(current)}</div></div>`;}
function table(page,compact=false){let cols=columns[page];if(!cols)return '';let rows=data[page];return `<table><thead><tr>${cols.map(c=>`<th>${labels[c]||titleCase(c)}</th>`).join('')}${compact?'':'<th>Actions</th>'}</tr></thead><tbody>${rows.map((r,i)=>`<tr>${cols.map(c=>`<td>${c==='status'||c==='attendance'||c==='role'?`<span class="status ${String(r[c]).toLowerCase()}">${r[c]}</span>`:(r[c]??'')}</td>`).join('')}${compact?'':`<td><button class="btn danger" onclick="removeRow('${page}',${i})">Delete</button>${page==='User Requests' && r.status==='Pending'
  ? `<button class="btn secondary" onclick="assign(${i})">Assign</button>`
  : ''}
${page==='User Requests' && r.status==='Assigned'
  ? `<button class="btn" onclick="updateRequestStatus(${i}, 'Completed')">Mark Completed</button>`
  : ''}</td>`}</tr>`).join('')}</tbody></table>`}
function go(page){current=page;render()}document.getElementById('nav').addEventListener('click',e=>{let b=e.target.closest('[data-page]');if(b)go(b.dataset.page)});
function filterRows(){let q=document.getElementById('search').value.toLowerCase();document.querySelectorAll('#tableWrap tbody tr').forEach(r=>r.style.display=r.innerText.toLowerCase().includes(q)?'':'none')}
function removeRow(page,i){if(confirm('Delete this demonstration record?')){data[page].splice(i,1);render()}}

async function loadRequests() {
  try {
    const { data: requests, error } = await supabaseClient
      .from('collection_requests')
      .select('*')
      .order('created_at', { ascending: false });

    if (error) throw error;
    console.log('Supabase requests:', requests);
console.log('Request count:', requests?.length);

    const residentIds = [...new Set(requests.map(r => r.resident_id).filter(Boolean))];

    let profiles = [];
    if (residentIds.length) {
      const { data, error: profileError } = await supabaseClient
        .from('profiles')
        .select('id, full_name, phone')
        .in('id', residentIds);

      if (profileError) throw profileError;
      profiles = data || [];
    }

    const profileMap = Object.fromEntries(profiles.map(p => [p.id, p]));

    data['User Requests'] = requests.map(r => ({
      _id: r.id,
      name: profileMap[r.resident_id]?.full_name || 'Resident',
      place: r.address || '',
      phone: profileMap[r.resident_id]?.phone || '',
      description: r.description || '',
      waste: r.waste_type || '',
      status: r.status || 'Pending'
    }));

    render();
  } catch (error) {
    console.error('Could not load requests:', error);
    alert('Could not load requests from Supabase: ' + error.message);
  }
}

async function loadComplaints() {
  try {
    const { data: complaints, error } = await supabaseClient
      .from('complaints')
      .select('*')
      .order('created_at', { ascending: false });

    if (error) throw error;

    const residentIds = [
      ...new Set(complaints.map(c => c.resident_id).filter(Boolean))
    ];

    let profiles = [];

    if (residentIds.length) {
      const { data, error: profileError } = await supabaseClient
        .from('profiles')
        .select('id, full_name')
        .in('id', residentIds);

      if (profileError) throw profileError;
      profiles = data || [];
    }

    const profileMap = Object.fromEntries(
      profiles.map(p => [p.id, p])
    );

    data['Complaints'] = complaints.map(c => ({
      name: profileMap[c.resident_id]?.full_name || 'Resident',
      complaint: c.subject || '',
      reply: c.admin_reply || '',
      status: c.status || 'Open',
      _id: c.id
    }));

    render();

  } catch (error) {
    console.error('Could not load complaints:', error);
    alert('Could not load complaints: ' + error.message);
  }
}

async function loadPayments() {
  try {
    const { data: payments, error } = await supabaseClient
      .from('payments')
      .select('*')
      .order('created_at', { ascending: false });

    if (error) throw error;

    const residentIds = [
      ...new Set(payments.map(p => p.resident_id).filter(Boolean))
    ];

    let profiles = [];

    if (residentIds.length) {
      const { data, error: profileError } = await supabaseClient
        .from('profiles')
        .select('id, full_name')
        .in('id', residentIds);

      if (profileError) throw profileError;
      profiles = data || [];
    }

    const profileMap = Object.fromEntries(
      profiles.map(p => [p.id, p])
    );

    data['Payments'] = payments.map(p => ({
      name: profileMap[p.resident_id]?.full_name || 'Resident',
      amount: '₹' + p.amount,
      method: p.payment_method || '',
      reference: p.transaction_reference || '',
      status: p.status || 'Pending',
      _id: p.id
    }));

    render();

  } catch (error) {
    console.error('Could not load payments:', error);
    alert('Could not load payments: ' + error.message);
  }
}


async function loadWorkers() {
  try {
    const { data: workers, error } = await supabaseClient
      .from('worker_details')
      .select('worker_id, team_name, area, worker_code');

    if (error) throw error;

    const ids = workers.map(w => w.worker_id).filter(Boolean);

    let profiles = [];

    if (ids.length) {
      const { data, error } = await supabaseClient
        .from('profiles')
        .select('id, full_name, phone')
        .in('id', ids);

      if (error) throw error;
      profiles = data || [];
    }

    const profileMap = Object.fromEntries(
      profiles.map(p => [p.id, p])
    );

    data.Workers = workers.map(w => ({
      worker_code: w.worker_code || '',
      name: profileMap[w.worker_id]?.full_name || 'Worker',
      team: w.team_name || '',
      phone: profileMap[w.worker_id]?.phone || '',
      area: w.area || ''
    }));

    if (current === 'Workers') render();

  } catch (error) {
    console.error('Could not load workers:', error);
  }
}
async function updateRequestStatus(index, newStatus) {
  const request = data['User Requests'][index];

  try {
    const { error } = await supabaseClient
      .from('collection_requests')
      .update({ status: newStatus })
      .eq('id', request._id);

    if (error) throw error;

    await loadRequests();

    alert('Request status updated to ' + newStatus);
  } catch (error) {
    alert('Update failed: ' + error.message);
  }
}


async function assign(i) {
  const request = data['User Requests'][i];

  try {
    // Get available workers
    const { data: workers, error: workerError } = await supabaseClient
      .from('worker_details')
      .select('worker_id, team_name, area, worker_code');

    if (workerError) throw workerError;

    if (!workers || workers.length === 0) {
      alert('No workers found. Please add a worker first.');
      return;
    }

    // Display workers for selection
    const workerList = workers.map((w, index) =>
      `${index + 1}. ${w.worker_code} - ${w.team_name} (${w.area})`
    ).join('\n');

    const choice = prompt(
      'Select a worker by entering the number:\n\n' + workerList
    );

    if (choice === null) return;

    const selectedIndex = Number(choice) - 1;

    if (
      !Number.isInteger(selectedIndex) ||
      selectedIndex < 0 ||
      selectedIndex >= workers.length
    ) {
      alert('Invalid worker selection.');
      return;
    }

    const selectedWorker = workers[selectedIndex];

    // Assign worker and update request status
    const { error } = await supabaseClient
      .from('collection_requests')
      .update({
        assigned_worker: selectedWorker.worker_id,
        status: 'Assigned'
      })
      .eq('id', request._id);

    if (error) throw error;

    await loadRequests();

    alert('Request successfully assigned to ' + selectedWorker.worker_code);

  } catch (error) {
    alert('Assignment failed: ' + error.message);
  }
}


function openForm(){let cols=columns[current];if(!cols)return;document.getElementById('modalTitle').textContent='Add '+current+' record';const form=document.getElementById('recordForm');form.innerHTML=`<div class="form-grid">${cols.map(c=>`<div class="field"><label>${labels[c]||titleCase(c)}</label><input name="${c}" required placeholder="Enter ${labels[c]||c}"></div>`).join('')}</div><div class="modal-actions"><button type="button" class="btn secondary" onclick="closeForm()">Cancel</button><button class="btn" type="submit">Save record</button></div>`;document.getElementById('modal').classList.remove('hidden');form.onsubmit=e=>{e.preventDefault();let obj=Object.fromEntries(new FormData(form).entries());data[current].push(obj);closeForm();render()}}
function closeForm(){document.getElementById('modal').classList.add('hidden')}document.getElementById('closeModal').onclick=closeForm;document.getElementById('modal').addEventListener('click',e=>{if(e.target.id==='modal')closeForm()});render();
async function checkAdminAccess() {
  const { data: sessionData, error: sessionError } =
    await supabaseClient.auth.getSession();

  if (sessionError || !sessionData.session) {
    window.location.replace('login.html');
    return;
  }

  const user = sessionData.session.user;

  const { data: profile, error: profileError } =
    await supabaseClient
      .from('profiles')
      .select('role')
      .eq('id', user.id)
      .single();

  if (profileError || profile?.role !== 'admin') {
    await supabaseClient.auth.signOut();
    window.location.replace('login.html');
    return;
  }

 loadRequests();
loadWorkers();
loadComplaints();
loadPayments();
}

checkAdminAccess();
window.addEventListener('pageshow', function () {
  checkAdminAccess();
});

document.getElementById('logoutBtn').addEventListener('click', async () => {
  const { error } = await supabaseClient.auth.signOut();

  if (error) {
    alert('Logout failed: ' + error.message);
    return;
  }

  window.location.href = 'login.html';
});

async function loadMessages() {
  const list = document.getElementById('messageList');
  if (!list) return;

  try {
    const { data: { user }, error: authError } =
      await supabaseClient.auth.getUser();

    if (authError || !user) throw new Error('Please log in again.');

    const { data, error } = await supabaseClient
      .from('collection_messages')
      .select('*')
      .or(`sender_id.eq.${user.id},receiver_id.eq.${user.id}`)
      .order('created_at', { ascending: false });

    if (error) throw error;

    list.innerHTML = data.length
      ? data.map(m => `
          <div class="panel">
            <b>${m.sender_id === user.id ? 'You' : 'Other user'}</b>
            <p>${String(m.message).replace(/</g, '&lt;').replace(/>/g, '&gt;')}</p>
            <small>${new Date(m.created_at).toLocaleString()}</small>
          </div>
        `).join('')
      : '<p>No messages yet.</p>';

  } catch (error) {
    list.textContent = 'Could not load messages: ' + error.message;
  }
}

async function sendMessage() {
  const receiver = document.getElementById('messageReceiver').value.trim();
  const message = document.getElementById('messageText').value.trim();

  if (!receiver || !message) {
    alert('Enter recipient ID and message.');
    return;
  }

  try {
    const { data: { user }, error: authError } =
      await supabaseClient.auth.getUser();

    if (authError || !user) throw new Error('Please log in again.');

    const { error } = await supabaseClient
      .from('collection_messages')
      .insert({
        sender_id: user.id,
        receiver_id: receiver,
        sender_role: 'admin',
        message: message
      });

    if (error) throw error;

    document.getElementById('messageText').value = '';
    alert('Message sent successfully!');
    loadMessages();

  } catch (error) {
    alert('Message failed: ' + error.message);
  }
}
