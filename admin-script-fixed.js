// Admin JavaScript - Versão Completamente Corrigida
console.log('Carregando admin-script-fixed.js');

document.addEventListener('DOMContentLoaded', function() {
    console.log('DOM carregado, inicializando admin script');
    
    // Inicializar todas as funcionalidades
    initTabs();
    initArticleForm();
    initNewsletterForm();
    initFormValidation();
    initAutoSave();
    initCharacterCounters();
    initTextareaAutoResize();
    initPreview();
    
    console.log('Todas as funcionalidades inicializadas');
});

// ========================================
// TAB FUNCTIONALITY - VERSÃO ROBUSTA
// ========================================
function initTabs() {
    console.log('Inicializando sistema de tabs');
    
    const tabButtons = document.querySelectorAll('.tab-btn');
    const tabContents = document.querySelectorAll('.tab-content');
    
    console.log(`Encontrados ${tabButtons.length} botões de tab e ${tabContents.length} conteúdos`);
    
    if (tabButtons.length === 0 || tabContents.length === 0) {
        console.error('Tabs não encontradas!');
        return;
    }
    
    tabButtons.forEach((button, index) => {
        console.log(`Configurando tab ${index + 1}: ${button.textContent}`);
        
        button.addEventListener('click', function(e) {
            e.preventDefault();
            e.stopPropagation();
            
            const targetTab = this.getAttribute('data-tab');
            console.log(`Clicou na tab: ${targetTab}`);
            
            // Remover active de todos os botões
            tabButtons.forEach(btn => {
                btn.classList.remove('active');
                console.log(`Removendo active de: ${btn.textContent}`);
            });
            
            // Remover active de todos os conteúdos
            tabContents.forEach(content => {
                content.classList.remove('active');
                console.log(`Removendo active de conteúdo: ${content.id}`);
            });
            
            // Adicionar active ao botão clicado
            this.classList.add('active');
            console.log(`Adicionando active ao botão: ${this.textContent}`);
            
            // Mostrar conteúdo correspondente
            const targetContent = document.getElementById(targetTab);
            if (targetContent) {
                targetContent.classList.add('active');
                console.log(`Mostrando conteúdo: ${targetTab}`);
                
                // Scroll para o topo do conteúdo
                targetContent.scrollIntoView({ behavior: 'smooth', block: 'start' });
            } else {
                console.error(`Conteúdo não encontrado: ${targetTab}`);
            }
        });
    });
    
    // Garantir que a primeira tab está ativa por padrão
    if (tabButtons.length > 0 && tabContents.length > 0) {
        const firstButton = tabButtons[0];
        const firstContent = tabContents[0];
        
        if (!firstButton.classList.contains('active')) {
            firstButton.classList.add('active');
        }
        if (!firstContent.classList.contains('active')) {
            firstContent.classList.add('active');
        }
        
        console.log('Primeira tab ativada por padrão');
    }
}

// ========================================
// ARTICLE FORM FUNCTIONALITY
// ========================================
function initArticleForm() {
    console.log('Inicializando formulário de artigos');
    
    const cancelEditBtn = document.getElementById('cancel-edit');
    if (cancelEditBtn) {
        cancelEditBtn.addEventListener('click', cancelEdit);
        console.log('Botão cancelar edição configurado');
    }
    
    // Auto-fill newsletter form when article is selected
    const articleSelect = document.getElementById('article_id');
    const subjectInput = document.getElementById('subject');
    const contentTextarea = document.getElementById('content');
    
    if (articleSelect && subjectInput && contentTextarea) {
        articleSelect.addEventListener('change', function() {
            const selectedOption = this.options[this.selectedIndex];
            if (selectedOption.value) {
                const articleTitle = selectedOption.text;
                subjectInput.value = `Novo artigo: ${articleTitle}`;
                contentTextarea.value = `Olá!\n\nTemos um novo artigo no nosso blog: "${articleTitle}"\n\nPode lê-lo aqui: [LINK]\n\nObrigada pela sua atenção!\n\nPaula Lopes`;
                console.log('Formulário de newsletter preenchido automaticamente');
            }
        });
    }
}

// ========================================
// NEWSLETTER FORM FUNCTIONALITY
// ========================================
function initNewsletterForm() {
    console.log('Inicializando formulário de newsletter');
    
    // Newsletter templates
    const templateCards = document.querySelectorAll('.template-card');
    templateCards.forEach(card => {
        card.addEventListener('click', function() {
            const templateType = this.getAttribute('onclick')?.match(/useTemplate\('([^']+)'\)/)?.[1];
            if (templateType) {
                useTemplate(templateType);
            }
        });
    });
}

// ========================================
// FORM VALIDATION
// ========================================
function initFormValidation() {
    console.log('Inicializando validação de formulários');
    
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            const requiredFields = this.querySelectorAll('[required]');
            let isValid = true;
            
            requiredFields.forEach(field => {
                if (!field.value.trim()) {
                    isValid = false;
                    field.style.borderColor = '#dc3545';
                    field.style.backgroundColor = '#f8d7da';
                } else {
                    field.style.borderColor = '';
                    field.style.backgroundColor = '';
                }
            });
            
            if (!isValid) {
                e.preventDefault();
                alert('Por favor, preencha todos os campos obrigatórios.');
                console.log('Formulário inválido - submissão cancelada');
            } else {
                console.log('Formulário válido - submissão permitida');
            }
        });
    });
}

// ========================================
// AUTO-SAVE FUNCTIONALITY
// ========================================
function initAutoSave() {
    console.log('Inicializando auto-save');
    
    const titleInput = document.getElementById('title');
    const contentTextarea = document.getElementById('content');
    const excerptTextarea = document.getElementById('excerpt');
    
    if (titleInput && contentTextarea) {
        // Save to localStorage every 30 seconds
        setInterval(function() {
            const draft = {
                title: titleInput.value,
                content: contentTextarea.value,
                excerpt: excerptTextarea ? excerptTextarea.value : ''
            };
            localStorage.setItem('article_draft', JSON.stringify(draft));
            console.log('Rascunho guardado automaticamente');
        }, 30000);
        
        // Load draft on page load
        const savedDraft = localStorage.getItem('article_draft');
        if (savedDraft) {
            const draft = JSON.parse(savedDraft);
            if (draft.title || draft.content) {
                if (confirm('Existe um rascunho guardado. Deseja carregá-lo?')) {
                    titleInput.value = draft.title;
                    contentTextarea.value = draft.content;
                    if (excerptTextarea) {
                        excerptTextarea.value = draft.excerpt;
                    }
                    console.log('Rascunho carregado');
                }
            }
        }
        
        // Clear draft on successful submit
        const articleForm = document.querySelector('.article-form');
        if (articleForm) {
            articleForm.addEventListener('submit', function() {
                localStorage.removeItem('article_draft');
                console.log('Rascunho limpo após submissão');
            });
        }
    }
}

// ========================================
// CHARACTER COUNTERS
// ========================================
function initCharacterCounters() {
    console.log('Inicializando contadores de caracteres');
    
    const textareas = document.querySelectorAll('textarea');
    textareas.forEach(textarea => {
        const maxLength = textarea.getAttribute('maxlength');
        if (maxLength) {
            const counter = document.createElement('div');
            counter.className = 'char-counter';
            counter.style.cssText = 'text-align: right; font-size: 0.8rem; color: var(--text-light); margin-top: 0.5rem;';
            textarea.parentNode.appendChild(counter);
            
            function updateCounter() {
                const remaining = maxLength - textarea.value.length;
                counter.textContent = `${remaining} caracteres restantes`;
                counter.style.color = remaining < 50 ? '#dc3545' : 'var(--text-light)';
            }
            
            textarea.addEventListener('input', updateCounter);
            updateCounter();
        }
    });
}

// ========================================
// TEXTAREA AUTO-RESIZE
// ========================================
function initTextareaAutoResize() {
    console.log('Inicializando auto-resize de textareas');
    
    const textareas = document.querySelectorAll('textarea');
    textareas.forEach(textarea => {
        textarea.addEventListener('input', function() {
            this.style.height = 'auto';
            this.style.height = this.scrollHeight + 'px';
        });
    });
}

// ========================================
// PREVIEW FUNCTIONALITY
// ========================================
function initPreview() {
    console.log('Inicializando funcionalidade de pré-visualização');
    
    const previewButton = document.createElement('button');
    previewButton.type = 'button';
    previewButton.className = 'btn btn-secondary';
    previewButton.textContent = 'Pré-visualizar';
    previewButton.style.marginLeft = '1rem';
    
    const articleForm = document.querySelector('.article-form');
    if (articleForm) {
        const submitButton = articleForm.querySelector('button[type="submit"]');
        if (submitButton) {
            submitButton.parentNode.appendChild(previewButton);
        }
    }
    
    previewButton.addEventListener('click', function() {
        const title = document.getElementById('title').value;
        const content = document.getElementById('content').value;
        const excerpt = document.getElementById('excerpt').value;
        
        if (!title || !content) {
            alert('Por favor, preencha o título e conteúdo para pré-visualizar.');
            return;
        }
        
        // Create preview window
        const previewWindow = window.open('', '_blank', 'width=800,height=600');
        previewWindow.document.write(`
            <!DOCTYPE html>
            <html lang="pt">
            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Pré-visualização - ${title}</title>
                <style>
                    body { font-family: 'Open Sans', sans-serif; line-height: 1.6; color: #333; max-width: 800px; margin: 0 auto; padding: 2rem; }
                    h1 { color: #D4AF37; font-family: 'Playfair Display', serif; }
                    .excerpt { background: #F4E4BC; padding: 1rem; border-radius: 8px; margin: 1rem 0; font-style: italic; }
                </style>
            </head>
            <body>
                <h1>${title}</h1>
                ${excerpt ? `<div class="excerpt">${excerpt}</div>` : ''}
                <div>${content}</div>
            </body>
            </html>
        `);
        
        console.log('Pré-visualização aberta');
    });
}

// ========================================
// EDIT ARTICLE FUNCTION
// ========================================
function editArticle(articleId) {
    console.log(`Editando artigo ID: ${articleId}`);
    
    const articleRow = document.querySelector(`[data-article-id="${articleId}"]`);
    if (!articleRow) {
        alert('Artigo não encontrado!');
        console.error('Artigo não encontrado:', articleId);
        return;
    }
    
    // Get article data from data attributes
    const title = articleRow.getAttribute('data-title');
    const content = articleRow.getAttribute('data-content');
    const excerpt = articleRow.getAttribute('data-excerpt');
    const status = articleRow.getAttribute('data-status');
    
    console.log('Dados do artigo:', { title, content, excerpt, status });
    
    // Populate the form
    document.getElementById('article_id').value = articleId;
    document.getElementById('title').value = title;
    document.getElementById('content').value = content;
    document.getElementById('excerpt').value = excerpt;
    document.getElementById('status').value = status;
    
    // Update form title and button
    document.getElementById('form-title').textContent = 'Editar Artigo';
    document.getElementById('submit-btn').textContent = 'Atualizar Artigo';
    document.getElementById('submit-btn').name = 'update_article';
    document.getElementById('cancel-edit').style.display = 'inline-block';
    
    // Scroll to form
    document.querySelector('.create-article').scrollIntoView({ behavior: 'smooth' });
    
    console.log('Formulário preenchido para edição');
}

// ========================================
// CANCEL EDIT FUNCTION
// ========================================
function cancelEdit() {
    console.log('Cancelando edição');
    
    // Reset form
    document.getElementById('article_id').value = '';
    document.getElementById('title').value = '';
    document.getElementById('content').value = '';
    document.getElementById('excerpt').value = '';
    document.getElementById('status').value = 'draft';
    
    // Update form title and button
    document.getElementById('form-title').textContent = 'Criar Novo Artigo';
    document.getElementById('submit-btn').textContent = 'Criar Artigo';
    document.getElementById('submit-btn').name = 'create_article';
    document.getElementById('cancel-edit').style.display = 'none';
    
    console.log('Formulário resetado para criação');
}

// ========================================
// NEWSLETTER TEMPLATE FUNCTIONS
// ========================================
function useTemplate(templateType) {
    console.log(`Usando template: ${templateType}`);
    
    const subjectInput = document.getElementById('subject');
    const contentTextarea = document.getElementById('content');
    
    if (!subjectInput || !contentTextarea) {
        console.error('Campos de newsletter não encontrados');
        return;
    }
    
    switch(templateType) {
        case 'new_article':
            subjectInput.value = 'Novo artigo no nosso blog!';
            contentTextarea.value = `Olá!

Temos um novo artigo no nosso blog que pensamos que vai interessar-lhe.

[CONTEÚDO DO ARTIGO]

Pode lê-lo na íntegra no nosso site.

Obrigada pela sua atenção!

Paula Lopes
Coach Educativo`;
            break;
            
        case 'welcome':
            subjectInput.value = 'Bem-vindo(a) à nossa newsletter!';
            contentTextarea.value = `Olá!

Bem-vindo(a) à nossa newsletter!

Estamos muito contentes por ter decidido acompanhar-nos nesta jornada de coaching educativo.

Nas próximas semanas, receberá:
- Artigos exclusivos sobre educação e desenvolvimento infantil
- Dicas práticas para pais e educadores
- Novidades sobre os nossos serviços
- Conteúdo inspirador sobre crescimento e aprendizagem

Obrigada por confiar em nós!

Paula Lopes
Coach Educativo`;
            break;
            
        case 'monthly':
            subjectInput.value = 'Newsletter mensal - Janeiro';
            contentTextarea.value = `Olá!

Esperamos que este novo ano traga muitas alegrias e aprendizagens!

Nesta newsletter mensal, partilhamos consigo:
- Os nossos artigos mais lidos do mês
- Dicas sazonais para esta época do ano
- Novidades e atualizações dos nossos serviços
- Uma reflexão sobre o crescimento e desenvolvimento

Desejamos-lhe um excelente mês!

Paula Lopes
Coach Educativo`;
            break;
    }
    
    // Scroll to form
    const newsletterFormSection = document.querySelector('.newsletter-form-section');
    if (newsletterFormSection) {
        newsletterFormSection.scrollIntoView({ behavior: 'smooth' });
    }
    
    console.log(`Template ${templateType} aplicado`);
}

// ========================================
// VIEW NEWSLETTER DETAILS
// ========================================
function viewNewsletterDetails(sendId) {
    console.log(`Visualizando detalhes da newsletter ID: ${sendId}`);
    alert('Funcionalidade de detalhes da newsletter será implementada em breve. ID: ' + sendId);
}

// ========================================
// DELETE CONFIRMATION
// ========================================
function confirmDelete(message) {
    return confirm(message || 'Tem certeza que deseja eliminar este item?');
}

console.log('admin-script-fixed.js carregado com sucesso');