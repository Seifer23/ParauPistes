(() => {
    const start = Date.now();
    const poll = () => {
        try {
            if (typeof t !== 'undefined' && t && t.p && t.l) {
                window.postMessage({ type: 'FROM_PAGE', paraules: t.p, lletres: t.l }, '*');
            } else if (Date.now() - start < 10000) {
                setTimeout(poll, 100);
            } else {
                window.postMessage({ type: 'FROM_PAGE', error: 't not found' }, '*');
            }
        } catch (error) {
            window.postMessage({ type: 'FROM_PAGE', error: error.message }, '*');
        }
    };
    poll();
})();
