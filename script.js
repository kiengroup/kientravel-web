const menuButton=document.querySelector('.menu-toggle');const nav=document.querySelector('.main-nav');menuButton.addEventListener('click',()=>{const open=nav.classList.toggle('open');menuButton.setAttribute('aria-expanded',String(open))});nav.querySelectorAll('a').forEach(a=>a.addEventListener('click',()=>{nav.classList.remove('open');menuButton.setAttribute('aria-expanded','false')}));
const observer=new IntersectionObserver(entries=>entries.forEach(entry=>{if(entry.isIntersecting){entry.target.classList.add('visible');observer.unobserve(entry.target)}}),{threshold:.12});document.querySelectorAll('.reveal').forEach(el=>observer.observe(el));
document.querySelectorAll('.filters button').forEach(button=>button.addEventListener('click',()=>{document.querySelector('.filters .active').classList.remove('active');button.classList.add('active');const filter=button.dataset.filter;document.querySelectorAll('.tour-card').forEach(card=>card.classList.toggle('hidden',filter!=='all'&&card.dataset.category!==filter))}));
document.querySelector('#lead-form').addEventListener('submit',event=>{event.preventDefault();const status=event.currentTarget.querySelector('.form-status');status.textContent='Cảm ơn bạn! Đây là form minh hoạ — Kientravel sẽ kết nối kênh nhận lead khi triển khai chính thức.'});
function openLinkedGuide() {
  const id = location.hash.slice(1);
  if (!id.startsWith('bai-')) return;
  const article = document.getElementById(id);
  const details = article?.querySelector('details');
  if (!details) return;
  const archive = article.closest('.guide-archive');
  if (archive) archive.open = true;
  details.open = true;
  if (archive) article.scrollIntoView({ block: 'start' });
}

window.addEventListener('hashchange', openLinkedGuide);
openLinkedGuide();
