const gallery = document.querySelector('.photo-gallery');
const filters = [...gallery.querySelectorAll('[data-theme]')];
const groups = [...gallery.querySelectorAll('.gallery-group')];
const photos = [...gallery.querySelectorAll('[data-themes]')];
const photoViewer = gallery.querySelector('dialog');

for (const filter of filters) {
  filter.addEventListener('click', () => {
    const theme = filter.dataset.theme;
    for (const option of filters) {
      option.setAttribute('aria-pressed', String(option === filter));
    }
    for (const photo of photos) {
      photo.hidden = Boolean(theme) && !photo.dataset.themes.split('|').includes(theme);
    }
    for (const group of groups) {
      group.hidden = !group.querySelector('[data-themes]:not([hidden])');
    }
    gallery.querySelector('.gallery-status').textContent = `${photos.filter(photo => !photo.hidden).length} ảnh`;
  });
}

for (const photo of photos) {
  photo.querySelector('button').addEventListener('click', () => {
    const caption = photo.querySelector('figcaption').textContent;
    const viewerImage = photoViewer.querySelector('img');
    viewerImage.src = photo.querySelector('img').src;
    viewerImage.alt = caption;
    photoViewer.querySelector('figcaption').textContent = caption;
    photoViewer.showModal();
  });
}
