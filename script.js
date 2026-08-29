// Funzione per aprire l'immagine ingrandita
function apriImmagine(src, caption) {

    let modal = document.getElementById('imageModal');
    if (!modal) {
        modal = document.createElement('div');
        modal.id = 'imageModal';
        modal.className = 'modal';
        modal.innerHTML = `
            <div class="modal-content">
                <span class="close">&times;</span>
                <img class="modal-image" id="modalImg">
                <div class="modal-caption" id="modalCaption"></div>
            </div>
        `;
        document.body.appendChild(modal);
        
        modal.querySelector('.close').onclick = chiudiImmagine;
        modal.onclick = function(e) {
            if (e.target === modal) chiudiImmagine();
        };
        document.onkeydown = function(e) {
            if (e.key === 'Escape') chiudiImmagine();
        };
    }
    
    const modalImg = document.getElementById('modalImg');
    const modalCaption = document.getElementById('modalCaption');
    
    modalImg.src = src;
    modalCaption.textContent = caption;
    
    modal.style.display = 'flex';
    
    document.body.style.overflow = 'hidden';
}

// Funzione per chiudere l'immagine ingrandita
function chiudiImmagine() {
    const modal = document.getElementById('imageModal');
    if (modal) {
        modal.style.display = 'none';
        document.body.style.overflow = 'auto';
    }
}