const menuButton=document.querySelector('.menu-toggle');const nav=document.querySelector('.main-nav');menuButton.addEventListener('click',()=>{const open=nav.classList.toggle('open');menuButton.setAttribute('aria-expanded',String(open))});nav.querySelectorAll('a').forEach(a=>a.addEventListener('click',()=>{nav.classList.remove('open');menuButton.setAttribute('aria-expanded','false')}));
const leadForm = document.querySelector('#lead-form');
leadForm.addEventListener('submit', event => event.preventDefault());
leadForm.querySelector('button').addEventListener('click', () => {
  if (leadForm.reportValidity()) leadForm.querySelector('.form-status').textContent = 'Cảm ơn bạn! Đây là form minh hoạ — Enjoy Japan Travel sẽ kết nối kênh nhận lead khi triển khai chính thức.';
});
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
