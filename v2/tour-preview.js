const tourPreview = document.querySelector('.tour-preview');

for (const button of document.querySelectorAll('.tour-view')) {
  button.addEventListener('click', () => {
    const card = button.closest('.tour-card');
    tourPreview.querySelector('h2').textContent = card.querySelector('h3').textContent;
    tourPreview.querySelector('.tour-preview-route').textContent = card.querySelector('.card-body > p').textContent;
    tourPreview.querySelector('.tour-preview-duration').textContent = card.querySelector('.tour-duration').textContent;
    tourPreview.querySelector('.tour-preview-price').textContent = card.querySelector('.tour-price').textContent;
    tourPreview.showModal();
  });
}

tourPreview.querySelector('a').addEventListener('click', () => tourPreview.close());
