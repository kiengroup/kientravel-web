const serviceField = document.querySelector('#lead-form select[name="service"]');

for (const link of document.querySelectorAll('.service-link[data-service]')) {
  link.addEventListener('click', () => {
    serviceField.value = link.dataset.service;
  });
}
